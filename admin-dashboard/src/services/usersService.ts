import { collection, getDocs } from 'firebase/firestore';
import { db } from '../lib/firebase';
import type { User } from '../types';

const USERS_COLLECTION = 'users';

export async function getUsers(): Promise<User[]> {
  try {
    const querySnapshot = await getDocs(collection(db, USERS_COLLECTION));
    const users: User[] = [];
    querySnapshot.forEach((doc) => {
      const data = doc.data();
      users.push({
        id: doc.id,
        ...data,
      } as User);
    });
    
    return users;
  } catch (error) {
    console.error("Error getting users:", error);
    return [];
  }
}
