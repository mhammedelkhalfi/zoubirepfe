import { Component, AfterViewInit, OnInit, OnDestroy } from '@angular/core';
import { Router } from '@angular/router';
import { interval, Subscription, of } from 'rxjs';
import { switchMap, catchError, finalize } from 'rxjs/operators';
import { HttpClient, HttpErrorResponse } from '@angular/common/http';
import { environment } from '../../../environments/environment';

interface Stats {
  yearsExperience: number;
  clientsHelped: number;
  successRate: number;
  personalizedApproach: number;
}

interface Service {
  id: number;
  title: string;
  description: string;
  price: string;
  icon: string;
  color: string;
  image: string;
}

interface Testimonial {
  id: number;
  name: string;
  position: string;
  content: string;
  rating: number;
  image: string;
}

interface HomeData {
  stats: Stats;
  services: Service[];
  testimonials: Testimonial[];
}

@Component({
  selector: 'app-home',
  standalone: false,
  templateUrl: './home.component.html',
  styleUrl: './home.component.css'
})
export class HomeComponent implements AfterViewInit, OnInit, OnDestroy {
  stats: Stats = {
    yearsExperience: 15,
    clientsHelped: 1458,
    successRate: 95,
    personalizedApproach: 100
  };

  services: Service[] = [
    {
      id: 1,
      title: 'Career Coaching',
      description: 'Personalized guidance for your career journey',
      price: '1999 MAD',
      icon: 'fa-user-tie',
      color: 'blue',
      image: 'assets/imgs/CareerCoaching.png'
    },
    {
      id: 2,
      title: 'Resume Review',
      description: 'Professional resume optimization',
      price: '299 MAD',
      icon: 'fa-file-alt',
      color: 'purple',
      image: 'assets/imgs/ResumeReview.jpg'
    },
    {
      id: 3,
      title: 'Interview Prep',
      description: 'Comprehensive interview preparation',
      price: '1799 MAD',
      icon: 'fa-comments',
      color: 'purple',
      image: 'assets/imgs/interview-preparation.jpg'
    }
  ];

  testimonials: Testimonial[] = [
    {
      id: 1,
      name: 'Zoubire halli',
      position: 'Software Engineer',
      content: 'The coaching sessions were transformative for my career.',
      rating: 5,
      image: 'assets/imgs/zoubire.jpg'
    },
    {
      id: 2,
      name: 'Zineb Slaiba',
      position: 'Marketing Director',
      content: 'Professional and insightful guidance throughout my career transition.',
      rating: 5,
      image: 'assets/imgs/zineb.jpg'
    }
  ];

  isLoading = false;
  error: string | null = null;
  private updateSubscription: Subscription | undefined;

  constructor(
    private router: Router,
    private http: HttpClient
  ) {}

  async ngOnInit() {
    try {
      // Temporarily use static data instead of API call
      this.isLoading = false;
      // Comment out API call until backend is ready
      // await this.loadData();
      // this.setupPeriodicUpdates();
    } catch (error) {
      console.error('Error initializing component:', error);
      this.error = 'Failed to load data. Please try again later.';
    }
  }

  private setupPeriodicUpdates() {
    this.updateSubscription = interval(30000) // Update every 30 seconds
      .pipe(
        switchMap(() => this.loadData()),
        catchError(error => {
          console.error('Error in periodic update:', error);
          return of(null);
        })
      )
      .subscribe();
  }

  private async loadData() {
    this.isLoading = true;
    this.error = null;

    try {
      const data = await this.http.get<HomeData>(`${environment.apiUrl}/home-data`).toPromise();
      if (data) {
        this.stats = data.stats;
        this.services = data.services;
        this.testimonials = data.testimonials;
      }
    } catch (error) {
      console.error('Error loading home data:', error);

      if (error instanceof HttpErrorResponse) {
        switch (error.status) {
          case 0:
            this.error = 'Unable to connect to the server. Please check your internet connection.';
            break;
          case 404:
            this.error = 'The requested data could not be found.';
            break;
          case 500:
            this.error = 'Server error. Please try again later.';
            break;
          default:
            this.error = `Error loading data (${error.status}): ${error.message}`;
        }
      } else {
        this.error = 'An unexpected error occurred. Please try again later.';
      }
    } finally {
      this.isLoading = false;
    }
  }

  ngAfterViewInit() {
    // Mobile menu toggle
    const mobileMenuButton = document.getElementById('mobile-menu-button');
    const mobileMenu = document.getElementById('mobile-menu');

    if (mobileMenuButton && mobileMenu) {
      mobileMenuButton.addEventListener('click', () => {
        mobileMenu.classList.toggle('hidden');
      });
    }

    // Smooth scrolling for navigation links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
      anchor.addEventListener('click', (e: Event) => {
        e.preventDefault();

        const targetId = (e.currentTarget as HTMLAnchorElement).getAttribute('href');
        const targetElement = document.querySelector(targetId || '') as HTMLElement;

        if (targetElement) {
          // Close mobile menu if open
          if (mobileMenu && !mobileMenu.classList.contains('hidden')) {
            mobileMenu.classList.add('hidden');
          }

          // Scroll to target
          window.scrollTo({
            top: targetElement.offsetTop - 80,
            behavior: 'smooth'
          });
        }
      });
    });

    // Add shadow to navbar on scroll
    window.addEventListener('scroll', () => {
      const nav = document.querySelector('nav');
      if (nav) {
        if (window.scrollY > 10) {
          nav.classList.add('shadow-lg');
        } else {
          nav.classList.remove('shadow-lg');
        }
      }
    });
  }

  ngOnDestroy() {
    if (this.updateSubscription) {
      this.updateSubscription.unsubscribe();
    }
  }

  bookSession() {
    this.router.navigate(['/auth/login']);
  }
}
