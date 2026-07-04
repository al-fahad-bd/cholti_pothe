import { collection, getDocs, doc, getDoc, setDoc, deleteDoc } from 'firebase/firestore';
import { db } from '../lib/firebase';
import type { HistoricalPlace } from '../types';
import { mockPlaces } from '../data/mockPlaces';

const PLACES_COLLECTION = 'places';

export async function getPlaceById(id: string): Promise<HistoricalPlace | null> {
  try {
    const docSnap = await getDoc(doc(db, PLACES_COLLECTION, id));
    if (docSnap.exists()) {
      return {
        id: docSnap.id,
        ...docSnap.data(),
      } as HistoricalPlace;
    }
    return null;
  } catch (error) {
    console.error("Error getting place by ID:", error);
    throw error;
  }
}

export async function getPlaces(): Promise<HistoricalPlace[]> {
  try {
    const querySnapshot = await getDocs(collection(db, PLACES_COLLECTION));
    const places: HistoricalPlace[] = [];
    querySnapshot.forEach((doc) => {
      const data = doc.data();
      places.push({
        id: doc.id,
        ...data,
      } as HistoricalPlace);
    });
    
    // If empty, return mock data for now, or just empty array
    if (places.length === 0) {
      console.warn("No places in Firestore, falling back to mock data");
      return mockPlaces;
    }
    
    return places;
  } catch (error) {
    console.error("Error getting places:", error);
    return mockPlaces; // Fallback to mock on error
  }
}

export async function addPlace(place: HistoricalPlace) {
  try {
    // Generate a new document reference with a custom ID or auto-generated ID
    // Based on user screenshot, the document ID is like "ahsan_manzil"
    // Let's use nameLower or id
    const docId = place.id || place.name.toLowerCase().replace(/ /g, '_');
    
    // For timestamps we can use Timestamp.now() or just ISO string based on current data
    const placeData = {
      ...place,
      createdAt: place.createdAt || new Date().toISOString(),
      updatedAt: new Date().toISOString(),
    };
    
    await setDoc(doc(db, PLACES_COLLECTION, docId), placeData);
    return docId;
  } catch (error) {
    console.error("Error adding place:", error);
    throw error;
  }
}

export async function deletePlace(id: string) {
  try {
    await deleteDoc(doc(db, PLACES_COLLECTION, id));
  } catch (error) {
    console.error("Error deleting place:", error);
    throw error;
  }
}
