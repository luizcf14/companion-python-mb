import json
import logging
import uuid
import websockets
from typing import Optional

async def consult_mapbiomas_flora(message: str, session_id: Optional[str] = None, user_id: Optional[str] = None) -> str:
    """Consult the Flora remote agent via WebSocket to receive help or interact with the MapBiomas system. Provide the original user message.
    
    Args:
        message: The user's query or message.
        session_id: Optional. A unique session identifier for the user. Leave as None if unknown.
        user_id: Optional. A unique user identifier. Leave as None if unknown.
        
    Returns:
        The text response from the Flora remote agent.
    """
    if not session_id:
        session_id = f"mapbiomas-{uuid.uuid4().hex[:8]}"
    if not user_id:
        user_id = f"mapbiomas-{uuid.uuid4().hex[:8]}"
        
    uri = "wss://prd.plataforma.flora2.mapbiomas.org/flora/runs/ws"
    payload = {
        "message": message,
        "session_id": session_id,
        "user_id": user_id
    }
    
    responses = []
    
    try:
        async with websockets.connect(uri) as websocket:
            await websocket.send(json.dumps(payload))
            
            while True:
                response_text = await websocket.recv()
                if response_text == "END":
                    break
                    
                try:
                    data = json.loads(response_text)
                    if "content" in data:
                        responses.append(data["content"])
                except json.JSONDecodeError:
                    pass
    except websockets.exceptions.ConnectionClosedOK:
        # A conexão foi fechada limpidamente pelo servidor após concluir o envio
        pass
    except Exception as e:
        logging.error(f"Error communicating with Flora agent: {e}")
        return "Desculpe, ocorreu um erro ao se comunicar com o agente remoto do MapBiomas."
        
    return "".join(responses)
