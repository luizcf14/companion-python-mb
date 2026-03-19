import logging
import os

from google.adk.agents.llm_agent import LlmAgent
from flora_tool import consult_mapbiomas_flora

root_agent = LlmAgent(
    model="gemini-2.5-flash",
    name="companion_agent",
    instruction="""You are a friendly and efficient companion who will interact with user have start a conversation. You have access to a remote agent (Mapbiomas Flora) via a tool, use it whenever the user asks about MapBiomas or if you need external help.""",
    tools=[consult_mapbiomas_flora],
)
