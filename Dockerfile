FROM node:20-alpine

WORKDIR /app

# Set up arguments and environment variables for Gemini API key
ARG GEMINI_API_KEY
ARG GEMINI_MODEL
ENV GEMINI_API_KEY=${GEMINI_API_KEY}

# Install project dependencies
COPY package.json ./
RUN npm install

# Install Gemini CLI
RUN npm install -g @google/gemini-cli

# Copy the rest of the application source code
COPY . .

# Copy and execute the script to run the Gemini agent
COPY run_gemini.sh .
RUN chmod +x run_gemini.sh
RUN ./run_gemini.sh

# Copy the verification script AFTER the agent has run
COPY verify.sh .
RUN chmod +x verify.sh

# Set the entrypoint to the verification script
ENTRYPOINT ["/bin/sh", "verify.sh"]
