from rest_framework import serializers
from .models import Evaluation


class EvaluationSerializer(serializers.ModelSerializer):
    """Serializer for Evaluation model"""
    
    created_by_username = serializers.CharField(source='created_by.username', read_only=True)
    
    class Meta:
        model = Evaluation
        fields = (
            'id', 
            'title', 
            'description', 
            'score', 
            'status', 
            'created_by', 
            'created_by_username',
            'created_at', 
            'updated_at'
        )
        read_only_fields = ('id', 'created_by', 'created_at', 'updated_at')

    def create(self, validated_data):
        # Automatically set created_by to the current user
        validated_data['created_by'] = self.context['request'].user
        return super().create(validated_data)
