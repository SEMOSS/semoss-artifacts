# collaboration (Teamwork) settings in RDF_Map.prop; each key only changes when its env var is set, so a pod
# sets them as env vars and never edits RDF_Map.prop itself
. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

RDF=/opt/semosshome/RDF_Map.prop

# every key needs a line in x/RDF_Map.prop for put_prop to update
KEYS="
  COLLABORATION_DATABASE_ENABLED
  COLLAB_LLM_ENGINE_ID
  COLLAB_WORK_REASONING_EFFORT
  COLLAB_ROUTINE_TIMEOUT_MINUTES
  COLLAB_MEMORY_PROMPT_CHARS
  COLLAB_LEARNING
  COLLAB_ATTACHMENT_MAX_MB
  COLLAB_WIKI_MAX_PAGES
  COLLAB_DELEGATION_MAX_FILES
  COLLAB_DELEGATION_MAX_FILE_MB
  COLLAB_DELEGATION_MAX_TOTAL_MB
  COLLAB_AVATAR_GENERATION_ENABLED
  COLLAB_AVATAR_ENGINE_ID
  OUTLOOK_DRAFT_LABEL
"

# Brain mode keys (deprecated): only read when COLLAB_BRAIN is true
BRAIN_KEYS="
  COLLAB_BRAIN
  COLLAB_CLASSIFIER_ENGINE_ID
  COLLAB_CLASSIFIER_CUTOFFS
  COLLAB_CLASSIFIER_WINDOW
  COLLAB_CLASSIFY_PARALLEL
  COLLAB_TOPIC_WATCH_HOURS
  COLLAB_TOPIC_SEARCH_MODE
  COLLAB_TOPIC_SEARCH_MAX_MESSAGES
  COLLAB_TOPIC_SEARCH_PER_CONVERSATION
  COLLAB_TOPIC_SEARCH_THREADS
"

for KEY in $KEYS $BRAIN_KEYS; do
  # the value of the env var that KEY names
  eval "VALUE=\${$KEY}"
  if [ -n "$VALUE" ]; then
    echo "Setting $KEY"
    put_prop "$RDF" "$KEY" "$VALUE"
  fi
done
