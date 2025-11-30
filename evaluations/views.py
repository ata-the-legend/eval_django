from rest_framework import viewsets, filters
from rest_framework.permissions import IsAuthenticated
from django_filters.rest_framework import DjangoFilterBackend
from drf_spectacular.utils import extend_schema, OpenApiParameter

from .models import Evaluation
from .serializers import EvaluationSerializer


class EvaluationViewSet(viewsets.ModelViewSet):
    """
    ViewSet for managing evaluations.
    
    Provides CRUD operations for evaluations with pagination.
    Users can only view/edit their own evaluations unless they are admins.
    """
    
    queryset = Evaluation.objects.all()
    serializer_class = EvaluationSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, filters.SearchFilter, filters.OrderingFilter]
    filterset_fields = ['status', 'created_by']
    search_fields = ['title', 'description']
    ordering_fields = ['created_at', 'updated_at', 'score', 'title']
    ordering = ['-created_at']

    def get_queryset(self):
        """
        Filter queryset based on user role.
        Regular users can only see their own evaluations.
        Admins can see all evaluations.
        """
        user = self.request.user
        if user.is_admin:
            return Evaluation.objects.all()
        return Evaluation.objects.filter(created_by=user)

    @extend_schema(
        summary="List evaluations",
        description="Get a paginated list of evaluations. Regular users see only their own evaluations, admins see all.",
        parameters=[
            OpenApiParameter(name='status', description='Filter by status', required=False, type=str),
            OpenApiParameter(name='search', description='Search in title and description', required=False, type=str),
            OpenApiParameter(name='ordering', description='Order by field (prefix with - for descending)', required=False, type=str),
        ]
    )
    def list(self, request, *args, **kwargs):
        return super().list(request, *args, **kwargs)

    @extend_schema(
        summary="Create evaluation",
        description="Create a new evaluation",
    )
    def create(self, request, *args, **kwargs):
        return super().create(request, *args, **kwargs)

    @extend_schema(
        summary="Get evaluation details",
        description="Retrieve details of a specific evaluation",
    )
    def retrieve(self, request, *args, **kwargs):
        return super().retrieve(request, *args, **kwargs)

    @extend_schema(
        summary="Update evaluation",
        description="Update an evaluation",
    )
    def update(self, request, *args, **kwargs):
        return super().update(request, *args, **kwargs)

    @extend_schema(
        summary="Partial update evaluation",
        description="Partially update an evaluation",
    )
    def partial_update(self, request, *args, **kwargs):
        return super().partial_update(request, *args, **kwargs)

    @extend_schema(
        summary="Delete evaluation",
        description="Delete an evaluation",
    )
    def destroy(self, request, *args, **kwargs):
        return super().destroy(request, *args, **kwargs)
