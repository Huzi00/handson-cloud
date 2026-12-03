if [ -f "config.env" ]; then
    echo "Config ready"
else
    echo "Missing config.env"
fi

if [ -z "$APP_REGION" ]; then
    echo "APP_REGION not set"
else    
    echo "Region: $APP_REGION"
fi    