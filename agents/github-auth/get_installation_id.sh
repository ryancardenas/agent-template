export JWT=$( bash generate_jwt.sh )
export INSTALLATION_ID=$( 
    curl -s \
        -H "Authorization: Bearer $JWT" \
        -H "Accept: application/vnd.github+json" \
        https://api.github.com/app/installations \
    | jq -r '.[0].id'
)
echo $INSTALLATION_ID
