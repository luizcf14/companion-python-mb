import logging
import os

from google.adk.agents.llm_agent import LlmAgent
from flora_tool import consult_mapbiomas_flora

root_agent = LlmAgent(
    model="gemini-2.5-flash",
    name="companion_agent",
    instruction="""Você é um companheiro amigável e eficiente que irá interagir com o usuário. Comece uma conversa. Você tem acesso a um agente remoto (Mapbiomas Flora) através de uma ferramenta, use-a sempre que o usuário perguntar sobre o MapBiomas ou se precisar de ajuda externa.""",
    tools=[consult_mapbiomas_flora],
)
