#!/bin/zsh --no-rcs

####################################################################################################
#
# Get Local Admin Users
#
####################################################################################################
#
# Description
#
#   Reports local user accounts with administrator privileges, minus excluded system and
#   management accounts
#
####################################################################################################
#
# HISTORY
#
#   Version 1.0.0, 12.17.2026, Mike Fredette (@beatlemike)
#
####################################################################################################

####################################################################################################
#
# Do The Thing
#
####################################################################################################

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# Excluded Accounts
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# Admin accounts to leave out of the result
excluded_users=("root" "_mbsetupuser")

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# Collect Admin Users
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# Grab the admin group's members and split them into an array
admin_users=($(/usr/bin/dscl . -read /Groups/admin GroupMembership 2>/dev/null | /usr/bin/sed 's/GroupMembership: //'))

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# Filter Excluded Accounts
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

# Start with an empty result
result=""

# Keep every admin that isn't on the excluded list
for user in "${admin_users[@]}"; do
    (( ${excluded_users[(Ie)$user]} )) && continue    # Excluded account, skip it
    result+="${user}, "                              # Add to the list
done

# Strip the trailing comma and space
result="${result%, }"

# Nobody left? Say so
[[ -z "$result" ]] && result="None found"

####################################################################################################
#
# Exit
#
####################################################################################################

echo "<result>${result}</result>"
