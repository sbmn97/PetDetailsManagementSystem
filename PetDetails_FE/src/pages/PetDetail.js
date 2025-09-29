import React, { useState, useEffect } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { ArrowLeft, Edit, Trash2 } from 'lucide-react';
import toast from 'react-hot-toast';
import api from '../utils/api';
import Navbar from '../components/Navbar';

const PetDetail = () => {
  const [pet, setPet] = useState(null);
  const [loading, setLoading] = useState(true);
  const navigate = useNavigate();
  const { id } = useParams();

  useEffect(() => {
    fetchPet();
  }, [id]);

  const fetchPet = async () => {
    try {
      const response = await api.get(`/pets/${id}`);
      setPet(response.data.pet);
    } catch (error) {
      toast.error('Failed to fetch pet details');
      navigate('/dashboard');
    } finally {
      setLoading(false);
    }
  };

  const handleDeletePet = async () => {
    if (window.confirm(`Are you sure you want to delete ${pet.name}?`)) {
      try {
        await api.delete(`/pets/${id}`);
        toast.success(`${pet.name} deleted successfully`);
        navigate('/dashboard');
      } catch (error) {
        toast.error('Failed to delete pet');
      }
    }
  };

  if (loading) {
    return (
      <div>
        <Navbar />
        <div className="min-h-screen flex items-center justify-center">
          <div className="animate-spin rounded-full h-32 w-32 border-b-2 border-blue-600"></div>
        </div>
      </div>
    );
  }

  if (!pet) {
    return (
      <div>
        <Navbar />
        <div className="min-h-screen flex items-center justify-center">
          <div className="text-center">
            <h2 className="text-2xl font-bold text-gray-900">Pet not found</h2>
            <button
              onClick={() => navigate('/dashboard')}
              className="mt-4 text-blue-600 hover:text-blue-700"
            >
              Back to Dashboard
            </button>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div>
      <Navbar />
      <div className="max-w-4xl mx-auto py-6 px-4 sm:px-6 lg:px-8">
        <div className="mb-6 flex items-center justify-between">
          <div className="flex items-center space-x-4">
            <button
              onClick={() => navigate('/dashboard')}
              className="flex items-center space-x-2 text-gray-600 hover:text-gray-800 transition-colors"
            >
              <ArrowLeft size={20} />
              <span>Back to Dashboard</span>
            </button>
          </div>
          
          <div className="flex space-x-2">
            <button
              onClick={() => navigate(`/edit-pet/${pet.id}`)}
              className="flex items-center space-x-2 bg-yellow-600 text-white px-4 py-2 rounded-md hover:bg-yellow-700 transition-colors"
            >
              <Edit size={16} />
              <span>Edit</span>
            </button>
            <button
              onClick={handleDeletePet}
              className="flex items-center space-x-2 bg-red-600 text-white px-4 py-2 rounded-md hover:bg-red-700 transition-colors"
            >
              <Trash2 size={16} />
              <span>Delete</span>
            </button>
          </div>
        </div>

        <div className="bg-white shadow-md rounded-lg overflow-hidden">
          {/* Pet Header */}
          <div className="bg-blue-600 text-white px-6 py-4">
            <h1 className="text-3xl font-bold">{pet.name}</h1>
            <p className="text-blue-100 text-lg">{pet.species} {pet.breed && `• ${pet.breed}`}</p>
          </div>

          {/* Basic Information */}
          <div className="p-6">
            <h2 className="text-xl font-semibold text-gray-800 mb-4">Basic Information</h2>
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
              {pet.age && (
                <div className="bg-gray-50 p-3 rounded-md">
                  <div className="text-sm font-medium text-gray-600">Age</div>
                  <div className="text-lg font-semibold text-gray-900">{pet.age} years</div>
                </div>
              )}
              
              {pet.color && (
                <div className="bg-gray-50 p-3 rounded-md">
                  <div className="text-sm font-medium text-gray-600">Color</div>
                  <div className="text-lg font-semibold text-gray-900">{pet.color}</div>
                </div>
              )}
              
              {pet.weight && (
                <div className="bg-gray-50 p-3 rounded-md">
                  <div className="text-sm font-medium text-gray-600">Weight</div>
                  <div className="text-lg font-semibold text-gray-900">{pet.weight} kg</div>
                </div>
              )}
              
              <div className="bg-gray-50 p-3 rounded-md">
                <div className="text-sm font-medium text-gray-600">Added</div>
                <div className="text-lg font-semibold text-gray-900">
                  {new Date(pet.created_at).toLocaleDateString()}
                </div>
              </div>
            </div>

            {/* Detailed Information */}
            <div className="space-y-6">
              {pet.medical_history && (
                <div>
                  <h3 className="text-lg font-medium text-gray-800 mb-2">Medical History</h3>
                  <div className="bg-gray-50 p-4 rounded-md">
                    <p className="text-gray-700 whitespace-pre-line">{pet.medical_history}</p>
                  </div>
                </div>
              )}

              {pet.vaccination_records && (
                <div>
                  <h3 className="text-lg font-medium text-gray-800 mb-2">Vaccination Records</h3>
                  <div className="bg-gray-50 p-4 rounded-md">
                    <p className="text-gray-700 whitespace-pre-line">{pet.vaccination_records}</p>
                  </div>
                </div>
              )}

              {pet.dietary_requirements && (
                <div>
                  <h3 className="text-lg font-medium text-gray-800 mb-2">Dietary Requirements</h3>
                  <div className="bg-gray-50 p-4 rounded-md">
                    <p className="text-gray-700 whitespace-pre-line">{pet.dietary_requirements}</p>
                  </div>
                </div>
              )}

              {pet.behavioral_notes && (
                <div>
                  <h3 className="text-lg font-medium text-gray-800 mb-2">Behavioral Notes</h3>
                  <div className="bg-gray-50 p-4 rounded-md">
                    <p className="text-gray-700 whitespace-pre-line">{pet.behavioral_notes}</p>
                  </div>
                </div>
              )}

              {pet.emergency_contact && (
                <div>
                  <h3 className="text-lg font-medium text-gray-800 mb-2">Emergency Contact</h3>
                  <div className="bg-gray-50 p-4 rounded-md">
                    <p className="text-gray-700">{pet.emergency_contact}</p>
                  </div>
                </div>
              )}

              {pet.veterinarian_info && (
                <div>
                  <h3 className="text-lg font-medium text-gray-800 mb-2">Veterinarian Information</h3>
                  <div className="bg-gray-50 p-4 rounded-md">
                    <p className="text-gray-700 whitespace-pre-line">{pet.veterinarian_info}</p>
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default PetDetail;