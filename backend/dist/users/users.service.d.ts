import { Repository } from 'typeorm';
import { User } from './entities/user.entity';
export declare class UsersService {
    private usersRepository;
    constructor(usersRepository: Repository<User>);
    create(createUserDto: any): Promise<User>;
    findByEmail(email: string): Promise<User | null>;
    findById(id: string): Promise<User | null>;
    findByRestaurant(restaurantId: string): Promise<User[]>;
    update(id: string, updateUserDto: any): Promise<User>;
    remove(id: string): Promise<void>;
}
