import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { Plus, Edit, Trash2, Eye } from 'lucide-react';
import toast from 'react-hot-toast';
import api from '../utils/api';
import Navbar from '../components/Navbar';

const Dashboard = () => {
  const [pets, setPets] = useState([]);
  const [loading, setLoading] = useState(true);
  const navigate = useNavigate();

  useEffect(() => {
    fetchPets();
  }, []);

  const fetchPets = async () => {
    try {
      const response = await api.get('/pets');
      setPets(response.data.pets);
    } catch (error) {
      toast.error('Failed to fetch pets');
    } finally {
      setLoading(false);
    }
  };

  const handleDeletePet = async (petId, petName) => {
    if (window.confirm(`Are you sure you want to delete ${petName}?`)) {
      try {
        await api.delete(`/pets/${petId}`);
        toast.success(`${petName} deleted successfully`);
        fetchPets(); // Refresh the list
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

  return (
    <div>
      <Navbar />
      <div className="max-w-7xl mx-auto py-6 px-4 sm:px-6 lg:px-8">
        <div className="flex justify-between items-center mb-6">
          <h1 className="text-3xl font-bold text-gray-900">My Pets</h1>
          <button
            onClick={() => navigate('/add-pet')}
            className="flex items-center space-x-2 bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition-colors"
          >
            <Plus size={20} />
            <span>Add Pet</span>
          </button>
        </div>

        {pets.length === 0 ? (
          <div className="text-center py-12">
            <div className="text-gray-500 text-lg">No pets found</div>
            <p className="text-gray-400 mt-2">Click "Add Pet" to get started!</p>
          </div>
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            {pets.map((pet) => (
              <div
                key={pet.id}
                className="bg-white rounded-lg shadow-md p-6 border border-gray-200"
              >
                <div className="flex justify-between items-start mb-4">
                  <div>
                    <h3 className="text-xl font-semibold text-gray-900">{pet.name}</h3>
                    <p className="text-gray-600">{pet.species} • {pet.breed}</p>
                  </div>
                </div>

                <div className="space-y-2 mb-4">
                  {pet.age && <p className="text-sm text-gray-600">Age: {pet.age} years</p>}
                  {pet.color && <p className="text-sm text-gray-600">Color: {pet.color}</p>}
                  {pet.weight && <p className="text-sm text-gray-600">Weight: {pet.weight} kg</p>}
                </div>

                <div className="flex space-x-2">
                  <button
                    onClick={() => navigate(`/pet/${pet.id}`)}
                    className="flex items-center space-x-1 bg-green-600 text-white px-3 py-1 rounded text-sm hover:bg-green-700 transition-colors"
                  >
                    <Eye size={16} />
                    <span>View</span>
                  </button>
                  <button
                    onClick={() => navigate(`/edit-pet/${pet.id}`)}
                    className="flex items-center space-x-1 bg-yellow-600 text-white px-3 py-1 rounded text-sm hover:bg-yellow-700 transition-colors"
                  >
                    <Edit size={16} />
                    <span>Edit</span>
                  </button>
                  <button
                    onClick={() => handleDeletePet(pet.id, pet.name)}
                    className="flex items-center space-x-1 bg-red-600 text-white px-3 py-1 rounded text-sm hover:bg-red-700 transition-colors"
                  >
                    <Trash2 size={16} />
                    <span>Delete</span>
                  </button>
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
};

export default Dashboard;