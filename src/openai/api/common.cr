# Common API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Common API ===

    # List containers
    # List Containers
    def list_containers(limit : Int64? = nil, order : String? = nil, after : String? = nil) : ContainerListResource
      path = "/containers"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      path = "/containers?#{params}" unless params.empty?
      response = request("GET", path)
      ContainerListResource.from_json(response.body)
    end

    # Create container
    # Create Container
    def create_container(request_body : CreateContainerBody? = nil) : ContainerResource
      path = "/containers"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      ContainerResource.from_json(response.body)
    end

    # Retrieve container
    # Retrieve Container
    def retrieve_container(container_id : String) : ContainerResource
      path = "/containers/#{container_id}"
      response = request("GET", path)
      ContainerResource.from_json(response.body)
    end

    # Delete a container
    # Delete Container
    def delete_container(container_id : String) : Nil
      path = "/containers/#{container_id}"
      response = request("DELETE", path)
      nil
    end

    # List container files
    # List Container files
    def list_container_files(container_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil) : ContainerFileListResource
      path = "/containers/#{container_id}/files"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      path = "/containers/#{container_id}/files?#{params}" unless params.empty?
      response = request("GET", path)
      ContainerFileListResource.from_json(response.body)
    end

    # Create container file
    # Create a Container File
    #
    # You can send either a multipart/form-data request with the raw file content, or a JSON request with a file ID.
    def create_container_file(container_id : String, request_body : CreateContainerFileBody) : ContainerFileResource
      path = "/containers/#{container_id}/files"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      ContainerFileResource.from_json(response.body)
    end

    # Retrieve container file
    # Retrieve Container File
    def retrieve_container_file(container_id : String, file_id : String) : ContainerFileResource
      path = "/containers/#{container_id}/files/#{file_id}"
      response = request("GET", path)
      ContainerFileResource.from_json(response.body)
    end

    # Delete a container file
    # Delete Container File
    def delete_container_file(container_id : String, file_id : String) : Nil
      path = "/containers/#{container_id}/files/#{file_id}"
      response = request("DELETE", path)
      nil
    end

    # Retrieve container file content
    # Retrieve Container File Content
    def retrieve_container_file_content(container_id : String, file_id : String) : Nil
      path = "/containers/#{container_id}/files/#{file_id}/content"
      response = request("GET", path)
      nil
    end

    # List items
    # List all items for a conversation with the given ID.
    def list_conversation_items(conversation_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil, include_value : Array(IncludeEnum)? = nil) : ConversationItemList
      path = "/conversations/#{conversation_id}/items"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["include"] = include_value.to_s if include_value
      path = "/conversations/#{conversation_id}/items?#{params}" unless params.empty?
      response = request("GET", path)
      ConversationItemList.from_json(response.body)
    end

    # Create items
    # Create items in a conversation with the given ID.
    def create_conversation_items(conversation_id : String, request_body : CreateConversationItemsRequestBody, include_value : Array(IncludeEnum)? = nil) : ConversationItemList
      path = "/conversations/#{conversation_id}/items"
      params = URI::Params.new
      params["include"] = include_value.to_s if include_value
      path = "/conversations/#{conversation_id}/items?#{params}" unless params.empty?
      response = request("POST", path, body: request_body.to_json)
      ConversationItemList.from_json(response.body)
    end

    # Retrieve an item
    # Get a single item from a conversation with the given IDs.
    def get_conversation_item(conversation_id : String, item_id : String, include_value : Array(IncludeEnum)? = nil) : ConversationItem
      path = "/conversations/#{conversation_id}/items/#{item_id}"
      params = URI::Params.new
      params["include"] = include_value.to_s if include_value
      path = "/conversations/#{conversation_id}/items/#{item_id}?#{params}" unless params.empty?
      response = request("GET", path)
      ConversationItem.from_json(response.body)
    end

    # Delete an item
    # Delete an item from a conversation with the given IDs.
    def delete_conversation_item(conversation_id : String, item_id : String) : ConversationResource
      path = "/conversations/#{conversation_id}/items/#{item_id}"
      response = request("DELETE", path)
      ConversationResource.from_json(response.body)
    end

    # List all organization and project API keys.
    # List organization API keys
    def admin_api_keys_list(after : String? = nil, order : String? = nil, limit : Int64? = nil) : ApiKeyList
      path = "/organization/admin_api_keys"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      params["limit"] = limit.to_s if limit
      path = "/organization/admin_api_keys?#{params}" unless params.empty?
      response = request("GET", path)
      ApiKeyList.from_json(response.body)
    end

    # Create admin API key
    # Create an organization admin API key
    def admin_api_keys_create(request_body : AdminApiKeysCreateRequestBody) : AdminApiKey
      path = "/organization/admin_api_keys"
      response = request("POST", path, body: request_body.to_json)
      AdminApiKey.from_json(response.body)
    end

    # Retrieve admin API key
    # Retrieve a single organization API key
    def admin_api_keys_get(key_id : String) : AdminApiKey
      path = "/organization/admin_api_keys/#{key_id}"
      response = request("GET", path)
      AdminApiKey.from_json(response.body)
    end

    # Delete admin API key
    # Delete an organization admin API key
    def admin_api_keys_delete(key_id : String) : AdminApiKeysDeleteResponse
      path = "/organization/admin_api_keys/#{key_id}"
      response = request("DELETE", path)
      AdminApiKeysDeleteResponse.from_json(response.body)
    end

    # List audit logs
    # List user actions and configuration changes within this organization.
    def list_audit_logs(effective_at : ListAuditLogsEffectiveAt? = nil, project_ids : Array(String)? = nil, event_types : Array(AuditLogEventType)? = nil, actor_ids : Array(String)? = nil, actor_emails : Array(String)? = nil, resource_ids : Array(String)? = nil, limit : Int64? = nil, after : String? = nil, before : String? = nil) : ListAuditLogsResponse
      path = "/organization/audit_logs"
      params = URI::Params.new
      params["effective_at"] = effective_at.to_s if effective_at
      params["project_ids[]"] = project_ids.to_s if project_ids
      params["event_types[]"] = event_types.to_s if event_types
      params["actor_ids[]"] = actor_ids.to_s if actor_ids
      params["actor_emails[]"] = actor_emails.to_s if actor_emails
      params["resource_ids[]"] = resource_ids.to_s if resource_ids
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      path = "/organization/audit_logs?#{params}" unless params.empty?
      response = request("GET", path)
      ListAuditLogsResponse.from_json(response.body)
    end

    # List organization certificates
    # List uploaded certificates for this organization.
    def list_organization_certificates(limit : Int64? = nil, after : String? = nil, order : String? = nil) : ListCertificatesResponse
      path = "/organization/certificates"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/certificates?#{params}" unless params.empty?
      response = request("GET", path)
      ListCertificatesResponse.from_json(response.body)
    end

    # Upload certificate
    # Upload a certificate to the organization. This does **not** automatically activate the certificate.
    #
    # Organizations can upload up to 50 certificates.
    def upload_certificate(request_body : UploadCertificateRequest) : Certificate
      path = "/organization/certificates"
      response = request("POST", path, body: request_body.to_json)
      Certificate.from_json(response.body)
    end

    # Activate certificates for organization
    # Activate certificates at the organization level.
    #
    # You can atomically and idempotently activate up to 10 certificates at a time.
    def activate_organization_certificates(request_body : ToggleCertificatesRequest) : ListCertificatesResponse
      path = "/organization/certificates/activate"
      response = request("POST", path, body: request_body.to_json)
      ListCertificatesResponse.from_json(response.body)
    end

    # Deactivate certificates for organization
    # Deactivate certificates at the organization level.
    #
    # You can atomically and idempotently deactivate up to 10 certificates at a time.
    def deactivate_organization_certificates(request_body : ToggleCertificatesRequest) : ListCertificatesResponse
      path = "/organization/certificates/deactivate"
      response = request("POST", path, body: request_body.to_json)
      ListCertificatesResponse.from_json(response.body)
    end

    # Get certificate
    # Get a certificate that has been uploaded to the organization.
    #
    # You can get a certificate regardless of whether it is active or not.
    def get_certificate(certificate_id : String, include_value : Array(String)? = nil) : Certificate
      path = "/organization/certificates/#{certificate_id}"
      params = URI::Params.new
      params["include"] = include_value.to_s if include_value
      path = "/organization/certificates/#{certificate_id}?#{params}" unless params.empty?
      response = request("GET", path)
      Certificate.from_json(response.body)
    end

    # Modify certificate
    # Modify a certificate. Note that only the name can be modified.
    def modify_certificate(request_body : ModifyCertificateRequest) : Certificate
      path = "/organization/certificates/#{certificate_id}"
      response = request("POST", path, body: request_body.to_json)
      Certificate.from_json(response.body)
    end

    # Delete certificate
    # Delete a certificate from the organization.
    #
    # The certificate must be inactive for the organization and all projects.
    def delete_certificate : DeleteCertificateResponse
      path = "/organization/certificates/#{certificate_id}"
      response = request("DELETE", path)
      DeleteCertificateResponse.from_json(response.body)
    end

    # Costs
    # Get costs details for the organization.
    def usage_costs(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/costs"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/costs?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # List groups
    # Lists all groups in the organization.
    def list_groups(limit : Int64? = nil, after : String? = nil, order : String? = nil) : GroupListResource
      path = "/organization/groups"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/groups?#{params}" unless params.empty?
      response = request("GET", path)
      GroupListResource.from_json(response.body)
    end

    # Create group
    # Creates a new group in the organization.
    def create_group(request_body : CreateGroupBody) : GroupResponse
      path = "/organization/groups"
      response = request("POST", path, body: request_body.to_json)
      GroupResponse.from_json(response.body)
    end

    # Update group
    # Updates a group's information.
    def update_group(group_id : String, request_body : UpdateGroupBody) : GroupResourceWithSuccess
      path = "/organization/groups/#{group_id}"
      response = request("POST", path, body: request_body.to_json)
      GroupResourceWithSuccess.from_json(response.body)
    end

    # Delete group
    # Deletes a group from the organization.
    def delete_group(group_id : String) : GroupDeletedResource
      path = "/organization/groups/#{group_id}"
      response = request("DELETE", path)
      GroupDeletedResource.from_json(response.body)
    end

    # List group organization role assignments
    # Lists the organization roles assigned to a group within the organization.
    def list_group_role_assignments(group_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : RoleListResource
      path = "/organization/groups/#{group_id}/roles"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/groups/#{group_id}/roles?#{params}" unless params.empty?
      response = request("GET", path)
      RoleListResource.from_json(response.body)
    end

    # Assign organization role to group
    # Assigns an organization role to a group within the organization.
    def assign_group_role(group_id : String, request_body : PublicAssignOrganizationGroupRoleBody) : GroupRoleAssignment
      path = "/organization/groups/#{group_id}/roles"
      response = request("POST", path, body: request_body.to_json)
      GroupRoleAssignment.from_json(response.body)
    end

    # Unassign organization role from group
    # Unassigns an organization role from a group within the organization.
    def unassign_group_role(group_id : String, role_id : String) : DeletedRoleAssignmentResource
      path = "/organization/groups/#{group_id}/roles/#{role_id}"
      response = request("DELETE", path)
      DeletedRoleAssignmentResource.from_json(response.body)
    end

    # List group users
    # Lists the users assigned to a group.
    def list_group_users(group_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : UserListResource
      path = "/organization/groups/#{group_id}/users"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/groups/#{group_id}/users?#{params}" unless params.empty?
      response = request("GET", path)
      UserListResource.from_json(response.body)
    end

    # Add group user
    # Adds a user to a group.
    def add_group_user(group_id : String, request_body : CreateGroupUserBody) : GroupUserAssignment
      path = "/organization/groups/#{group_id}/users"
      response = request("POST", path, body: request_body.to_json)
      GroupUserAssignment.from_json(response.body)
    end

    # Remove group user
    # Removes a user from a group.
    def remove_group_user(group_id : String, user_id : String) : GroupUserDeletedResource
      path = "/organization/groups/#{group_id}/users/#{user_id}"
      response = request("DELETE", path)
      GroupUserDeletedResource.from_json(response.body)
    end

    # List invites
    # Returns a list of invites in the organization.
    def list_invites(limit : Int64? = nil, after : String? = nil) : InviteListResponse
      path = "/organization/invites"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      path = "/organization/invites?#{params}" unless params.empty?
      response = request("GET", path)
      InviteListResponse.from_json(response.body)
    end

    # Create invite
    # Create an invite for a user to the organization. The invite must be accepted by the user before they have access to the organization.
    def invite_user(request_body : InviteRequest) : Invite
      path = "/organization/invites"
      response = request("POST", path, body: request_body.to_json)
      Invite.from_json(response.body)
    end

    # Retrieve invite
    # Retrieves an invite.
    def retrieve_invite(invite_id : String) : Invite
      path = "/organization/invites/#{invite_id}"
      response = request("GET", path)
      Invite.from_json(response.body)
    end

    # Delete invite
    # Delete an invite. If the invite has already been accepted, it cannot be deleted.
    def delete_invite(invite_id : String) : InviteDeleteResponse
      path = "/organization/invites/#{invite_id}"
      response = request("DELETE", path)
      InviteDeleteResponse.from_json(response.body)
    end

    # List projects
    # Returns a list of projects.
    def list_projects(limit : Int64? = nil, after : String? = nil, include_archived : Bool? = nil) : ProjectListResponse
      path = "/organization/projects"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["include_archived"] = include_archived.to_s if include_archived
      path = "/organization/projects?#{params}" unless params.empty?
      response = request("GET", path)
      ProjectListResponse.from_json(response.body)
    end

    # Create project
    # Create a new project in the organization. Projects can be created and archived, but cannot be deleted.
    def create_project(request_body : ProjectCreateRequest) : Project
      path = "/organization/projects"
      response = request("POST", path, body: request_body.to_json)
      Project.from_json(response.body)
    end

    # Retrieve project
    # Retrieves a project.
    def retrieve_project(project_id : String) : Project
      path = "/organization/projects/#{project_id}"
      response = request("GET", path)
      Project.from_json(response.body)
    end

    # Modify project
    # Modifies a project in the organization.
    def modify_project(project_id : String, request_body : ProjectUpdateRequest) : Project
      path = "/organization/projects/#{project_id}"
      response = request("POST", path, body: request_body.to_json)
      Project.from_json(response.body)
    end

    # List project API keys
    # Returns a list of API keys in the project.
    def list_project_api_keys(project_id : String, limit : Int64? = nil, after : String? = nil) : ProjectApiKeyListResponse
      path = "/organization/projects/#{project_id}/api_keys"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      path = "/organization/projects/#{project_id}/api_keys?#{params}" unless params.empty?
      response = request("GET", path)
      ProjectApiKeyListResponse.from_json(response.body)
    end

    # Retrieve project API key
    # Retrieves an API key in the project.
    def retrieve_project_api_key(project_id : String, key_id : String) : ProjectApiKey
      path = "/organization/projects/#{project_id}/api_keys/#{key_id}"
      response = request("GET", path)
      ProjectApiKey.from_json(response.body)
    end

    # Delete project API key
    # Deletes an API key from the project.
    def delete_project_api_key(project_id : String, key_id : String) : ProjectApiKeyDeleteResponse
      path = "/organization/projects/#{project_id}/api_keys/#{key_id}"
      response = request("DELETE", path)
      ProjectApiKeyDeleteResponse.from_json(response.body)
    end

    # Archive project
    # Archives a project in the organization. Archived projects cannot be used or updated.
    def archive_project(project_id : String) : Project
      path = "/organization/projects/#{project_id}/archive"
      response = request("POST", path)
      Project.from_json(response.body)
    end

    # List project certificates
    # List certificates for this project.
    def list_project_certificates(project_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : ListCertificatesResponse
      path = "/organization/projects/#{project_id}/certificates"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/projects/#{project_id}/certificates?#{params}" unless params.empty?
      response = request("GET", path)
      ListCertificatesResponse.from_json(response.body)
    end

    # Activate certificates for project
    # Activate certificates at the project level.
    #
    # You can atomically and idempotently activate up to 10 certificates at a time.
    def activate_project_certificates(project_id : String, request_body : ToggleCertificatesRequest) : ListCertificatesResponse
      path = "/organization/projects/#{project_id}/certificates/activate"
      response = request("POST", path, body: request_body.to_json)
      ListCertificatesResponse.from_json(response.body)
    end

    # Deactivate certificates for project
    # Deactivate certificates at the project level. You can atomically and
    # idempotently deactivate up to 10 certificates at a time.
    def deactivate_project_certificates(project_id : String, request_body : ToggleCertificatesRequest) : ListCertificatesResponse
      path = "/organization/projects/#{project_id}/certificates/deactivate"
      response = request("POST", path, body: request_body.to_json)
      ListCertificatesResponse.from_json(response.body)
    end

    # List project groups
    # Lists the groups that have access to a project.
    def list_project_groups(project_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : ProjectGroupListResource
      path = "/organization/projects/#{project_id}/groups"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/projects/#{project_id}/groups?#{params}" unless params.empty?
      response = request("GET", path)
      ProjectGroupListResource.from_json(response.body)
    end

    # Add project group
    # Grants a group access to a project.
    def add_project_group(project_id : String, request_body : InviteProjectGroupBody) : ProjectGroup
      path = "/organization/projects/#{project_id}/groups"
      response = request("POST", path, body: request_body.to_json)
      ProjectGroup.from_json(response.body)
    end

    # Remove project group
    # Revokes a group's access to a project.
    def remove_project_group(project_id : String, group_id : String) : ProjectGroupDeletedResource
      path = "/organization/projects/#{project_id}/groups/#{group_id}"
      response = request("DELETE", path)
      ProjectGroupDeletedResource.from_json(response.body)
    end

    # List project rate limits
    # Returns the rate limits per model for a project.
    def list_project_rate_limits(project_id : String, limit : Int64? = nil, after : String? = nil, before : String? = nil) : ProjectRateLimitListResponse
      path = "/organization/projects/#{project_id}/rate_limits"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      path = "/organization/projects/#{project_id}/rate_limits?#{params}" unless params.empty?
      response = request("GET", path)
      ProjectRateLimitListResponse.from_json(response.body)
    end

    # Modify project rate limit
    # Updates a project rate limit.
    def update_project_rate_limits(project_id : String, rate_limit_id : String, request_body : ProjectRateLimitUpdateRequest) : ProjectRateLimit
      path = "/organization/projects/#{project_id}/rate_limits/#{rate_limit_id}"
      response = request("POST", path, body: request_body.to_json)
      ProjectRateLimit.from_json(response.body)
    end

    # List project service accounts
    # Returns a list of service accounts in the project.
    def list_project_service_accounts(project_id : String, limit : Int64? = nil, after : String? = nil) : ProjectServiceAccountListResponse
      path = "/organization/projects/#{project_id}/service_accounts"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      path = "/organization/projects/#{project_id}/service_accounts?#{params}" unless params.empty?
      response = request("GET", path)
      ProjectServiceAccountListResponse.from_json(response.body)
    end

    # Create project service account
    # Creates a new service account in the project. This also returns an unredacted API key for the service account.
    def create_project_service_account(project_id : String, request_body : ProjectServiceAccountCreateRequest) : ProjectServiceAccountCreateResponse
      path = "/organization/projects/#{project_id}/service_accounts"
      response = request("POST", path, body: request_body.to_json)
      ProjectServiceAccountCreateResponse.from_json(response.body)
    end

    # Retrieve project service account
    # Retrieves a service account in the project.
    def retrieve_project_service_account(project_id : String, service_account_id : String) : ProjectServiceAccount
      path = "/organization/projects/#{project_id}/service_accounts/#{service_account_id}"
      response = request("GET", path)
      ProjectServiceAccount.from_json(response.body)
    end

    # Delete project service account
    # Deletes a service account from the project.
    def delete_project_service_account(project_id : String, service_account_id : String) : ProjectServiceAccountDeleteResponse
      path = "/organization/projects/#{project_id}/service_accounts/#{service_account_id}"
      response = request("DELETE", path)
      ProjectServiceAccountDeleteResponse.from_json(response.body)
    end

    # List project users
    # Returns a list of users in the project.
    def list_project_users(project_id : String, limit : Int64? = nil, after : String? = nil) : ProjectUserListResponse
      path = "/organization/projects/#{project_id}/users"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      path = "/organization/projects/#{project_id}/users?#{params}" unless params.empty?
      response = request("GET", path)
      ProjectUserListResponse.from_json(response.body)
    end

    # Create project user
    # Adds a user to the project. Users must already be members of the organization to be added to a project.
    def create_project_user(project_id : String, request_body : ProjectUserCreateRequest) : ProjectUser
      path = "/organization/projects/#{project_id}/users"
      response = request("POST", path, body: request_body.to_json)
      ProjectUser.from_json(response.body)
    end

    # Retrieve project user
    # Retrieves a user in the project.
    def retrieve_project_user(project_id : String, user_id : String) : ProjectUser
      path = "/organization/projects/#{project_id}/users/#{user_id}"
      response = request("GET", path)
      ProjectUser.from_json(response.body)
    end

    # Modify project user
    # Modifies a user's role in the project.
    def modify_project_user(project_id : String, user_id : String, request_body : ProjectUserUpdateRequest) : ProjectUser
      path = "/organization/projects/#{project_id}/users/#{user_id}"
      response = request("POST", path, body: request_body.to_json)
      ProjectUser.from_json(response.body)
    end

    # Delete project user
    # Deletes a user from the project.
    def delete_project_user(project_id : String, user_id : String) : ProjectUserDeleteResponse
      path = "/organization/projects/#{project_id}/users/#{user_id}"
      response = request("DELETE", path)
      ProjectUserDeleteResponse.from_json(response.body)
    end

    # List organization roles
    # Lists the roles configured for the organization.
    def list_roles(limit : Int64? = nil, after : String? = nil, order : String? = nil) : PublicRoleListResource
      path = "/organization/roles"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/roles?#{params}" unless params.empty?
      response = request("GET", path)
      PublicRoleListResource.from_json(response.body)
    end

    # Create organization role
    # Creates a custom role for the organization.
    def create_role(request_body : PublicCreateOrganizationRoleBody) : Role
      path = "/organization/roles"
      response = request("POST", path, body: request_body.to_json)
      Role.from_json(response.body)
    end

    # Update organization role
    # Updates an existing organization role.
    def update_role(role_id : String, request_body : PublicUpdateOrganizationRoleBody) : Role
      path = "/organization/roles/#{role_id}"
      response = request("POST", path, body: request_body.to_json)
      Role.from_json(response.body)
    end

    # Delete organization role
    # Deletes a custom role from the organization.
    def delete_role(role_id : String) : RoleDeletedResource
      path = "/organization/roles/#{role_id}"
      response = request("DELETE", path)
      RoleDeletedResource.from_json(response.body)
    end

    # Audio speeches
    # Get audio speeches usage details for the organization.
    def usage_audio_speeches(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, user_ids : Array(String)? = nil, api_key_ids : Array(String)? = nil, models : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/audio_speeches"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["user_ids"] = user_ids.to_s if user_ids
      params["api_key_ids"] = api_key_ids.to_s if api_key_ids
      params["models"] = models.to_s if models
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/audio_speeches?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # Audio transcriptions
    # Get audio transcriptions usage details for the organization.
    def usage_audio_transcriptions(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, user_ids : Array(String)? = nil, api_key_ids : Array(String)? = nil, models : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/audio_transcriptions"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["user_ids"] = user_ids.to_s if user_ids
      params["api_key_ids"] = api_key_ids.to_s if api_key_ids
      params["models"] = models.to_s if models
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/audio_transcriptions?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # Code interpreter sessions
    # Get code interpreter sessions usage details for the organization.
    def usage_code_interpreter_sessions(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/code_interpreter_sessions"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/code_interpreter_sessions?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # Completions
    # Get completions usage details for the organization.
    def usage_completions(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, user_ids : Array(String)? = nil, api_key_ids : Array(String)? = nil, models : Array(String)? = nil, batch : Bool? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/completions"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["user_ids"] = user_ids.to_s if user_ids
      params["api_key_ids"] = api_key_ids.to_s if api_key_ids
      params["models"] = models.to_s if models
      params["batch"] = batch.to_s if batch
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/completions?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # Embeddings
    # Get embeddings usage details for the organization.
    def usage_embeddings(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, user_ids : Array(String)? = nil, api_key_ids : Array(String)? = nil, models : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/embeddings"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["user_ids"] = user_ids.to_s if user_ids
      params["api_key_ids"] = api_key_ids.to_s if api_key_ids
      params["models"] = models.to_s if models
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/embeddings?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # Images
    # Get images usage details for the organization.
    def usage_images(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, sources : Array(String)? = nil, sizes : Array(String)? = nil, project_ids : Array(String)? = nil, user_ids : Array(String)? = nil, api_key_ids : Array(String)? = nil, models : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/images"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["sources"] = sources.to_s if sources
      params["sizes"] = sizes.to_s if sizes
      params["project_ids"] = project_ids.to_s if project_ids
      params["user_ids"] = user_ids.to_s if user_ids
      params["api_key_ids"] = api_key_ids.to_s if api_key_ids
      params["models"] = models.to_s if models
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/images?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # Moderations
    # Get moderations usage details for the organization.
    def usage_moderations(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, user_ids : Array(String)? = nil, api_key_ids : Array(String)? = nil, models : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/moderations"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["user_ids"] = user_ids.to_s if user_ids
      params["api_key_ids"] = api_key_ids.to_s if api_key_ids
      params["models"] = models.to_s if models
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/moderations?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # Vector stores
    # Get vector stores usage details for the organization.
    def usage_vector_stores(start_time : Int64, end_time : Int64? = nil, bucket_width : String? = nil, project_ids : Array(String)? = nil, group_by : Array(String)? = nil, limit : Int64? = nil, page : String? = nil) : UsageResponse
      path = "/organization/usage/vector_stores"
      params = URI::Params.new
      params["start_time"] = start_time.to_s
      params["end_time"] = end_time.to_s if end_time
      params["bucket_width"] = bucket_width.to_s if bucket_width
      params["project_ids"] = project_ids.to_s if project_ids
      params["group_by"] = group_by.to_s if group_by
      params["limit"] = limit.to_s if limit
      params["page"] = page.to_s if page
      path = "/organization/usage/vector_stores?#{params}" unless params.empty?
      response = request("GET", path)
      UsageResponse.from_json(response.body)
    end

    # List users
    # Lists all of the users in the organization.
    def list_users(limit : Int64? = nil, after : String? = nil, emails : Array(String)? = nil) : UserListResponse
      path = "/organization/users"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["emails"] = emails.to_s if emails
      path = "/organization/users?#{params}" unless params.empty?
      response = request("GET", path)
      UserListResponse.from_json(response.body)
    end

    # Retrieve user
    # Retrieves a user by their identifier.
    def retrieve_user(user_id : String) : User
      path = "/organization/users/#{user_id}"
      response = request("GET", path)
      User.from_json(response.body)
    end

    # Modify user
    # Modifies a user's role in the organization.
    def modify_user(user_id : String, request_body : UserRoleUpdateRequest) : User
      path = "/organization/users/#{user_id}"
      response = request("POST", path, body: request_body.to_json)
      User.from_json(response.body)
    end

    # Delete user
    # Deletes a user from the organization.
    def delete_user(user_id : String) : UserDeleteResponse
      path = "/organization/users/#{user_id}"
      response = request("DELETE", path)
      UserDeleteResponse.from_json(response.body)
    end

    # List user organization role assignments
    # Lists the organization roles assigned to a user within the organization.
    def list_user_role_assignments(user_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : RoleListResource
      path = "/organization/users/#{user_id}/roles"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/organization/users/#{user_id}/roles?#{params}" unless params.empty?
      response = request("GET", path)
      RoleListResource.from_json(response.body)
    end

    # Assign organization role to user
    # Assigns an organization role to a user within the organization.
    def assign_user_role(user_id : String, request_body : PublicAssignOrganizationGroupRoleBody) : UserRoleAssignment
      path = "/organization/users/#{user_id}/roles"
      response = request("POST", path, body: request_body.to_json)
      UserRoleAssignment.from_json(response.body)
    end

    # Unassign organization role from user
    # Unassigns an organization role from a user within the organization.
    def unassign_user_role(user_id : String, role_id : String) : DeletedRoleAssignmentResource
      path = "/organization/users/#{user_id}/roles/#{role_id}"
      response = request("DELETE", path)
      DeletedRoleAssignmentResource.from_json(response.body)
    end

    # List project group role assignments
    # Lists the project roles assigned to a group within a project.
    def list_project_group_role_assignments(project_id : String, group_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : RoleListResource
      path = "/projects/#{project_id}/groups/#{group_id}/roles"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/projects/#{project_id}/groups/#{group_id}/roles?#{params}" unless params.empty?
      response = request("GET", path)
      RoleListResource.from_json(response.body)
    end

    # Assign project role to group
    # Assigns a project role to a group within a project.
    def assign_project_group_role(project_id : String, group_id : String, request_body : PublicAssignOrganizationGroupRoleBody) : GroupRoleAssignment
      path = "/projects/#{project_id}/groups/#{group_id}/roles"
      response = request("POST", path, body: request_body.to_json)
      GroupRoleAssignment.from_json(response.body)
    end

    # Unassign project role from group
    # Unassigns a project role from a group within a project.
    def unassign_project_group_role(project_id : String, group_id : String, role_id : String) : DeletedRoleAssignmentResource
      path = "/projects/#{project_id}/groups/#{group_id}/roles/#{role_id}"
      response = request("DELETE", path)
      DeletedRoleAssignmentResource.from_json(response.body)
    end

    # List project roles
    # Lists the roles configured for a project.
    def list_project_roles(project_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : PublicRoleListResource
      path = "/projects/#{project_id}/roles"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/projects/#{project_id}/roles?#{params}" unless params.empty?
      response = request("GET", path)
      PublicRoleListResource.from_json(response.body)
    end

    # Create project role
    # Creates a custom role for a project.
    def create_project_role(project_id : String, request_body : PublicCreateOrganizationRoleBody) : Role
      path = "/projects/#{project_id}/roles"
      response = request("POST", path, body: request_body.to_json)
      Role.from_json(response.body)
    end

    # Update project role
    # Updates an existing project role.
    def update_project_role(project_id : String, role_id : String, request_body : PublicUpdateOrganizationRoleBody) : Role
      path = "/projects/#{project_id}/roles/#{role_id}"
      response = request("POST", path, body: request_body.to_json)
      Role.from_json(response.body)
    end

    # Delete project role
    # Deletes a custom role from a project.
    def delete_project_role(project_id : String, role_id : String) : RoleDeletedResource
      path = "/projects/#{project_id}/roles/#{role_id}"
      response = request("DELETE", path)
      RoleDeletedResource.from_json(response.body)
    end

    # List project user role assignments
    # Lists the project roles assigned to a user within a project.
    def list_project_user_role_assignments(project_id : String, user_id : String, limit : Int64? = nil, after : String? = nil, order : String? = nil) : RoleListResource
      path = "/projects/#{project_id}/users/#{user_id}/roles"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["after"] = after.to_s if after
      params["order"] = order.to_s if order
      path = "/projects/#{project_id}/users/#{user_id}/roles?#{params}" unless params.empty?
      response = request("GET", path)
      RoleListResource.from_json(response.body)
    end

    # Assign project role to user
    # Assigns a project role to a user within a project.
    def assign_project_user_role(project_id : String, user_id : String, request_body : PublicAssignOrganizationGroupRoleBody) : UserRoleAssignment
      path = "/projects/#{project_id}/users/#{user_id}/roles"
      response = request("POST", path, body: request_body.to_json)
      UserRoleAssignment.from_json(response.body)
    end

    # Unassign project role from user
    # Unassigns a project role from a user within a project.
    def unassign_project_user_role(project_id : String, user_id : String, role_id : String) : DeletedRoleAssignmentResource
      path = "/projects/#{project_id}/users/#{user_id}/roles/#{role_id}"
      response = request("DELETE", path)
      DeletedRoleAssignmentResource.from_json(response.body)
    end

    # Create call
    # Create a new Realtime API call over WebRTC and receive the SDP answer needed
    # to complete the peer connection.
    def create_realtime_call(request_body : RealtimeCallCreateRequest) : JSON::Any
      path = "/realtime/calls"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      JSON::Any.from_json(response.body)
    end

    # Accept call
    # Accept an incoming SIP call and configure the realtime session that will
    # handle it.
    def accept_realtime_call(call_id : String, request_body : RealtimeSessionCreateRequestGA) : Nil
      path = "/realtime/calls/#{call_id}/accept"
      response = request("POST", path, body: request_body.to_json)
      nil
    end

    # Hang up call
    # End an active Realtime API call, whether it was initiated over SIP or
    # WebRTC.
    def hangup_realtime_call(call_id : String) : Nil
      path = "/realtime/calls/#{call_id}/hangup"
      response = request("POST", path)
      nil
    end

    # Refer call
    # Transfer an active SIP call to a new destination using the SIP REFER verb.
    def refer_realtime_call(call_id : String, request_body : RealtimeCallReferRequest) : Nil
      path = "/realtime/calls/#{call_id}/refer"
      response = request("POST", path, body: request_body.to_json)
      nil
    end

    # Reject call
    # Decline an incoming SIP call by returning a SIP status code to the caller.
    def reject_realtime_call(call_id : String, request_body : RealtimeCallRejectRequest? = nil) : Nil
      path = "/realtime/calls/#{call_id}/reject"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      nil
    end

    # Create client secret
    # Create a Realtime client secret with an associated session configuration.
    def create_realtime_client_secret(request_body : RealtimeCreateClientSecretRequest) : RealtimeCreateClientSecretResponse
      path = "/realtime/client_secrets"
      response = request("POST", path, body: request_body.to_json)
      RealtimeCreateClientSecretResponse.from_json(response.body)
    end

    # Create session
    # Create an ephemeral API token for use in client-side applications with the
    # Realtime API. Can be configured with the same session parameters as the
    # `session.update` client event.
    #
    # It responds with a session object, plus a `client_secret` key which contains
    # a usable ephemeral API token that can be used to authenticate browser clients
    # for the Realtime API.
    def create_realtime_session(request_body : RealtimeSessionCreateRequest) : RealtimeSessionCreateResponse
      path = "/realtime/sessions"
      response = request("POST", path, body: request_body.to_json)
      RealtimeSessionCreateResponse.from_json(response.body)
    end

    # Create transcription session
    # Create an ephemeral API token for use in client-side applications with the
    # Realtime API specifically for realtime transcriptions.
    # Can be configured with the same session parameters as the `transcription_session.update` client event.
    #
    # It responds with a session object, plus a `client_secret` key which contains
    # a usable ephemeral API token that can be used to authenticate browser clients
    # for the Realtime API.
    def create_realtime_transcription_session(request_body : RealtimeTranscriptionSessionCreateRequest) : RealtimeTranscriptionSessionCreateResponse
      path = "/realtime/transcription_sessions"
      response = request("POST", path, body: request_body.to_json)
      RealtimeTranscriptionSessionCreateResponse.from_json(response.body)
    end

    # Create a model response
    # Creates a model response. Provide [text](https://platform.openai.com/docs/guides/text) or
    # [image](https://platform.openai.com/docs/guides/images) inputs to generate [text](https://platform.openai.com/docs/guides/text)
    # or [JSON](https://platform.openai.com/docs/guides/structured-outputs) outputs. Have the model call
    # your own [custom code](https://platform.openai.com/docs/guides/function-calling) or use built-in
    # [tools](https://platform.openai.com/docs/guides/tools) like [web search](https://platform.openai.com/docs/guides/tools-web-search)
    # or [file search](https://platform.openai.com/docs/guides/tools-file-search) to use your own data
    # as input for the model's response.
    def create_response(request_body : CreateResponse) : Response
      path = "/responses"
      response = request("POST", path, body: request_body.to_json)
      Response.from_json(response.body)
    end

    # Streaming version of create_response
    def create_response_stream(request_body : CreateResponse, &block : Response ->)
      path = "/responses"
      request_stream("POST", path, body: request_body.to_json) do |response|
        EventStream(Response).new(response.body_io).each do |event|
          block.call(event)
        end
      end
    end

    # Get a model response
    # Retrieves a model response with the given ID.
    def get_response(response_id : String, include_value : Array(IncludeEnum)? = nil, stream : Bool? = nil, starting_after : Int64? = nil, include_obfuscation : Bool? = nil) : Response
      path = "/responses/#{response_id}"
      params = URI::Params.new
      params["include"] = include_value.to_s if include_value
      params["stream"] = stream.to_s if stream
      params["starting_after"] = starting_after.to_s if starting_after
      params["include_obfuscation"] = include_obfuscation.to_s if include_obfuscation
      path = "/responses/#{response_id}?#{params}" unless params.empty?
      response = request("GET", path)
      Response.from_json(response.body)
    end

    # Delete a model response
    # Deletes a model response with the given ID.
    def delete_response(response_id : String) : Nil
      path = "/responses/#{response_id}"
      response = request("DELETE", path)
      nil
    end

    # Cancel a response
    # Cancels a model response with the given ID. Only responses created with
    # the `background` parameter set to `true` can be cancelled.
    # [Learn more](https://platform.openai.com/docs/guides/background).
    def cancel_response(response_id : String) : Response
      path = "/responses/#{response_id}/cancel"
      response = request("POST", path)
      Response.from_json(response.body)
    end

    # List input items
    # Returns a list of input items for a given response.
    def list_input_items(response_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil, include_value : Array(IncludeEnum)? = nil) : ResponseItemList
      path = "/responses/#{response_id}/input_items"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["include"] = include_value.to_s if include_value
      path = "/responses/#{response_id}/input_items?#{params}" unless params.empty?
      response = request("GET", path)
      ResponseItemList.from_json(response.body)
    end

    # Create a conversation
    # Create a conversation.
    def create_conversation(request_body : CreateConversationBody? = nil) : ConversationResource
      path = "/conversations"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      ConversationResource.from_json(response.body)
    end

    # Retrieve a conversation
    # Get a conversation
    def get_conversation(conversation_id : String) : ConversationResource
      path = "/conversations/#{conversation_id}"
      response = request("GET", path)
      ConversationResource.from_json(response.body)
    end

    # Update a conversation
    def update_conversation(conversation_id : String, request_body : UpdateConversationBody? = nil) : ConversationResource
      path = "/conversations/#{conversation_id}"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      ConversationResource.from_json(response.body)
    end

    # Delete a conversation
    # Delete a conversation. Items in the conversation will not be deleted.
    def delete_conversation(conversation_id : String) : DeletedConversationResource
      path = "/conversations/#{conversation_id}"
      response = request("DELETE", path)
      DeletedConversationResource.from_json(response.body)
    end

    # List videos
    def list_videos(limit : Int64? = nil, order : OrderEnum? = nil, after : String? = nil) : VideoListResource
      path = "/videos"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      path = "/videos?#{params}" unless params.empty?
      response = request("GET", path)
      VideoListResource.from_json(response.body)
    end

    # Create video
    # Create a video
    def create_video(request_body : CreateVideoBody? = nil) : VideoResource
      path = "/videos"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      VideoResource.from_json(response.body)
    end

    # Retrieve video
    # Retrieve a video
    def get_video(video_id : String) : VideoResource
      path = "/videos/#{video_id}"
      response = request("GET", path)
      VideoResource.from_json(response.body)
    end

    # Delete video
    # Delete a video
    def delete_video(video_id : String) : DeletedVideoResource
      path = "/videos/#{video_id}"
      response = request("DELETE", path)
      DeletedVideoResource.from_json(response.body)
    end

    # Retrieve video content
    # Download video content
    def retrieve_video_content(video_id : String, variant : VideoContentVariant? = nil) : String
      path = "/videos/#{video_id}/content"
      params = URI::Params.new
      params["variant"] = variant.to_s if variant
      path = "/videos/#{video_id}/content?#{params}" unless params.empty?
      response = request("GET", path)
      response.body
    end

    # Remix video
    # Create a video remix
    def create_video_remix(video_id : String, request_body : CreateVideoRemixBody? = nil) : VideoResource
      path = "/videos/#{video_id}/remix"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      VideoResource.from_json(response.body)
    end

    # Get input token counts
    def getinputtokencounts(request_body : TokenCountsBody? = nil) : TokenCountsResource
      path = "/responses/input_tokens"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      TokenCountsResource.from_json(response.body)
    end

    # Compact a response
    # Compact conversation
    def compactconversation(request_body : CompactResponseMethodPublicBody? = nil) : CompactResource
      path = "/responses/compact"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      CompactResource.from_json(response.body)
    end
  end
end
