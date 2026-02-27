import { IsString, IsOptional, IsEnum, IsUUID } from 'class-validator';
import { TaskStatus, TaskPriority, TaskCategory } from '../entities/task.entity';

export class CreateTaskDto {
  @IsString()
  title: string;

  @IsOptional()
  @IsString()
  description?: string;

  @IsOptional()
  @IsEnum(TaskStatus)
  status?: TaskStatus;

  @IsOptional()
  @IsEnum(TaskPriority)
  priority?: TaskPriority;

  @IsOptional()
  @IsEnum(TaskCategory)
  category?: TaskCategory;

  @IsUUID()
  restaurantId: string;

  @IsOptional()
  @IsUUID()
  assignedToId?: string;

  @IsUUID()
  createdById: string;

  @IsOptional()
  dueDate?: Date;
}
