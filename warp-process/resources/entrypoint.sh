#!/bin/bash

# $1: EPSG code eg. "EPSG:3857"
# $2: input path
# $3: ouput path
gdalwarp -t_srs $1 $2 $3

exit 0
