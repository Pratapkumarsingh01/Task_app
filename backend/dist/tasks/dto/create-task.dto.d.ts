import { TaskStatus, TaskPriority, TaskCategory } from '../entities/task.entity';
export declare class CreateTaskDto {
    title: string;
    description?: string;
    status?: TaskStatus;
    priority?: TaskPriority;
    category?: TaskCategory;
    restaurantId: string;
    assignedToId?: string;
    createdById: string;
    dueDate?: Date;
}
