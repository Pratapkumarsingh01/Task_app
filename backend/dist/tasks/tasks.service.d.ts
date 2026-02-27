import { Repository } from 'typeorm';
import { Task, TaskStatus } from './entities/task.entity';
export declare class TasksService {
    private tasksRepository;
    constructor(tasksRepository: Repository<Task>);
    create(createTaskDto: any): Promise<Task>;
    findAll(restaurantId: string): Promise<Task[]>;
    findOne(id: string): Promise<Task | null>;
    update(id: string, updateTaskDto: any): Promise<Task>;
    remove(id: string): Promise<void>;
    findByStatus(restaurantId: string, status: TaskStatus): Promise<Task[]>;
    findByAssignee(restaurantId: string, assigneeId: string): Promise<Task[]>;
}
