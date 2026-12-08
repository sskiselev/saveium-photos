<script lang="ts">
  type Props = {
    variant?: 'icon' | 'inline';
    size?: 'tiny' | 'small' | 'medium' | 'large' | 'giant';
    class?: string;
  };

  let { variant = 'inline', size = 'medium', class: className = '' }: Props = $props();

  const sizes = {
    tiny: 'h-5',
    small: 'h-8',
    medium: 'h-10',
    large: 'h-16',
    giant: 'h-24',
  };
</script>

<span class="inline-flex max-w-full items-center gap-2 {sizes[size]} {className}">
  <img
    src="/saveium-logo.png"
    alt={variant === 'icon' ? 'Saveium Photos' : ''}
    class="h-full w-auto shrink-0 object-contain"
  />
  {#if variant === 'inline'}
    <span class="whitespace-nowrap text-lg font-semibold tracking-tight text-primary">Saveium Photos</span>
  {/if}
</span>
