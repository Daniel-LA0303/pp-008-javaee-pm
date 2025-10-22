<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="layout/header.jsp"/>

<main class="flex-1 py-8 px-4 sm:px-6 lg:px-10">
    <div class="mx-auto max-w-7xl ">
        <div class="mb-8 flex flex-wrap items-center justify-between gap-4">
            <h2 class="text-lg md:text-2xl font-bold tracking-tight text-gray-900">My Projects</h2>
            <button class="open-modal-btn new-project flex items-center justify-center gap-2 rounded-md bg-[#141414] cursor-pointer px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-opacity-90 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2">
                <svg fill="currentColor" height="16" viewBox="0 0 256 256" width="16" xmlns="http://www.w3.org/2000/svg">
                    <path d="M224,128a8,8,0,0,1-8,8H136v80a8,8,0,0,1-16,0V136H40a8,8,0,0,1,0-16h80V40a8,8,0,0,1,16,0v80h80A8,8,0,0,1,224,128Z"></path>
                </svg>
                <span>New Project</span>
            </button>
        </div>

        <!-- Personal projects -->
        <div class="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4" id="projects-container"></div>

        <h3 class="mt-8 text-2xl font-semibold text-gray-900">Projects I am assigned to</h3>
        <div class="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4" id="projects-container-to-asigned"></div>
    </div>
</main>

<!-- Modal -->
<div class="fixed inset-0 bg-black/50 z-50 hidden modal-overlay">
    <div class="bg-white rounded-lg shadow-lg w-full max-w-lg mx-0 md:mx-4 absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2">
        <div class="p-6">
            <div class="flex justify-between items-center mb-6">
                <h2 class="text-2xl font-bold text-gray-800">Add Project</h2>
                <button class="text-gray-400 hover:text-gray-600 close-btn cursor-pointer">
                    <span class="material-symbols-outlined text-xl">X</span>
                </button>
            </div>
            <form id="projectForm">
                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1" for="project-name">Project Name</label>
                    <input type="text" id="title" placeholder="Enter project name" class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                </div>
                <div class="mb-6">
                    <label class="block text-sm font-medium text-gray-700 mb-1" for="project-description">Description</label>
                    <textarea id="description" placeholder="Enter project description" rows="4" class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-indigo-500"></textarea>
                </div>
                <input type="hidden" id="projectId"/>
                <div class="mb-6">
                    <label class="block text-sm font-medium text-gray-700 mb-1" for="start_date">Start Date</label>
                    <input type="date" id="start_date" class="w-full px-4 py-2 border border-gray-300 rounded-md"/>
                </div>
                <div class="mb-6">
                    <label class="block text-sm font-medium text-gray-700 mb-1" for="end_date">End Date</label>
                    <input type="date" id="end_date" class="w-full px-4 py-2 border border-gray-300 rounded-md"/>
                </div>
                <div class="flex justify-end gap-4">
                    <button type="button" class="px-6 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 hover:bg-gray-50 close-btn cursor-pointer">Cancel</button>
                    <button type="submit" id="newProject" class="px-6 py-2 bg-gray-900 text-white rounded-md text-sm font-medium hover:bg-gray-800 cursor-pointer">Submit</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script type="text/javascript">
$(document).ready(function() {
    var email = getCookie('email');
    var userId = getCookie('userId');
    var projects;

    var url = "${pageContext.request.contextPath}/projects?email=" + encodeURIComponent(email);
    $.ajax({
        url: url,
        type: 'GET',
        success: function(response) {
            projects = response.projects;
            var projectsAsigned = response.projectsAsigned;

            // Render personal projects
            var cards = '';
            projects.forEach(function(project) {
                var title = project.title || '';
                var description = project.description || '';
                var startDate = project.startDate || '';
                var projectId = project.id;

				cards += '<div class="project-card bg-white hover:bg-gray-100 group rounded-lg shadow-sm overflow-hidden hover:shadow-md transition-shadow duration-300 overflow-hidden border border-gray-200 cursor-pointer">' +
				             '<a href="${pageContext.request.contextPath}/project?id=' + projectId + '" class="relative block">' +
				                 '<div class="absolute inset-0 bg-black/20 opacity-0 transition-opacity "></div>' +
				                 '<div class="p-4">' +
				                     '<h3 class="text-base font-semibold text-gray-900">' + title + '</h3>' +
				                     '<p class="mt-1 text-sm text-gray-500">' + description + '</p>' +
									 '<p class="mt-1 text-sm text-gray-500">' + startDate + '</p>' +
				                 '</div>' +
				             '</a>' +
				             '<div class="p-4 flex justify-between">' +
				                 '<button class="edit-project-btn px-2 py-0.5 text-blue-600 rounded-full text-xs w-18 cursor-pointer bg-blue-100 hover:bg-blue-200 transition-all duration-600" data-project-id="' + projectId + '">Edit</button>' +
				                 '<button class="delete-project-btn px-2 py-0.5 text-red-600 rounded-full text-xs w-18 cursor-pointer bg-red-100 hover:bg-red-200 transition-all duration-600" data-project-id="' + projectId + '">Delete</button>' +
				             '</div>' +
				         '</div>';
            });
            $('#projects-container').html(cards);

            // Render assigned projects
            var cardsAssigned = '';
            projectsAsigned.forEach(function(project) {
                var title = project.title || '';
                var description = project.description || '';
                var startDate = project.startDate || '';
                var projectId = project.id;

				cardsAssigned += '<div class="project-card group bg-white hover:bg-gray-100 rounded-lg shadow-sm overflow-hidden hover:shadow-md transition-shadow duration-300 overflow-hidden border border-gray-200">' +
				                     '<a href="${pageContext.request.contextPath}/project?id=' + projectId + '" class="relative block">' +
				                         '<div class="aspect-h-9 aspect-w-16 w-full bg-cover bg-center" ' +
				                             'style="background-image:url(\'https://source.unsplash.com/400x225/?office\');"></div>' +
				                         '<div class="absolute inset-0 bg-black/20 opacity-0 transition-opacity"></div>' +
				                         '<div class="p-4">' +
				                             '<h3 class="text-base font-semibold text-gray-900">' + title + '</h3>' +
				                             '<p class="mt-1 text-sm text-gray-500">' + description + '</p>' +
				                         '</div>' +
				                     '</a>' +
				                 '</div>';

            });
            $('#projects-container-to-asigned').html(cardsAssigned);
        },
        error: function(xhr, status, error) {
            console.error(error);
        }
    });

    // Delete project
    $('#projects-container').on('click', '.delete-project-btn', function() {
        var projectId = $(this).data('project-id');
        if (!confirm("¿Estás seguro de que deseas eliminar esta tarea?")) return;

        $.ajax({
            url: '${pageContext.request.contextPath}/projects',
            type: 'DELETE',
            contentType: 'application/json',
            dataType: 'json',
            data: JSON.stringify({ projectId: projectId, userId: parseInt(userId) }),
            success: function() { location.reload(); },
            error: function(xhr, status, error) { console.error(error); }
        });
    });

    // Edit project
    $('#projects-container').on('click', '.edit-project-btn', function() {
        var projectId = $(this).data('project-id');
        var project = projects.find(function(p) { return p.id === projectId; });
        if (project) {
            $('#projectId').val(project.id);
            $('#title').val(project.title);
            $('#description').val(project.description);
            $('#start_date').val(project.startDate);
            $('#end_date').val(project.endDate);
            $('.modal-overlay').fadeIn();
        }
    });

    // Add or update project
    $('#newProject').click(function(event) {
        event.preventDefault();
        var projectId = $('#projectId').val();
        var data = {
            title: $('#title').val(),
            description: $('#description').val(),
            startDate: $('#start_date').val(),
            endDate: $('#end_date').val(),
            userId: parseInt(userId)
        };
        if (projectId) data.projectId = parseInt(projectId);
        var method = projectId ? 'PUT' : 'POST';

        $.ajax({
            url: '${pageContext.request.contextPath}/projects',
            type: method,
            contentType: 'application/json',
            dataType: 'json',
            data: JSON.stringify(data),
            success: function() { location.reload(); },
            error: function(xhr) { console.error(xhr); }
        });
    });

    // Modal open/close
    $('.open-modal-btn, .new-project').on('click', function() {
        $('#projectId, #title, #description, #start_date, #end_date').val('');
        $('.modal-overlay').fadeIn();
    });
    $('.close-btn').on('click', function() { $('.modal-overlay').fadeOut(); });
    $('.modal-overlay').on('click', function(e) { if (e.target === this) $(this).fadeOut(); });

});
</script>

<jsp:include page="layout/footer.jsp"/>
