import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Restaurant } from './entities/restaurant.entity';

@Injectable()
export class RestaurantsService {
  constructor(
    @InjectRepository(Restaurant)
    private restaurantsRepository: Repository<Restaurant>,
  ) {}

  async create(createRestaurantDto: any): Promise<Restaurant> {
    const restaurant = this.restaurantsRepository.create({
      ...createRestaurantDto,
      nameLower: createRestaurantDto.name.toLowerCase(),
    });
    return this.restaurantsRepository.save(restaurant);
  }

  async findAll(): Promise<Restaurant[]> {
    return this.restaurantsRepository.find();
  }

  async findOne(id: string): Promise<Restaurant | null> {
    return this.restaurantsRepository.findOne({
      where: { id },
      relations: ['users'],
    });
  }

  async update(id: string, updateRestaurantDto: any): Promise<Restaurant> {
    if (updateRestaurantDto.name) {
      updateRestaurantDto.nameLower = updateRestaurantDto.name.toLowerCase();
    }
    await this.restaurantsRepository.update(id, updateRestaurantDto);
    return this.findOne(id);
  }

  async remove(id: string): Promise<void> {
    await this.restaurantsRepository.softDelete(id);
  }
}
