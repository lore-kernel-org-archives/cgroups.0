Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846323;
	b=Fo2omPwMaLAUWMYPAREM5p04z9Ks9cL8iQgJ1+sV/bMwFbI/gWh1pzTK0MWlk3qEkqaX
	 XoGCxdqcO+brRzFM3WISS5ifOrosCBMxBnQy4yJARdgqG0k4bXn9dmKskcXHA8PT7UzEy
	 h7SPcJF2MaPdiZ50neVXCVjI2LYshhEiFeCtc5zDXich+j4Yu3rzi+6OHHRTmV1aHCbLr
	 QYT2sZuX59xcoLyKPUtIgHxezH/+HNCvWHX1yQoW1KfMQL4sON9SGUcF/tGtuX9Mr1oWJ
	 WO2FjHvC8B3CWf+vbzanbcrBj9dYNexIF42Q/FQ202TbAUYRKTTWlbqJU8GnifTnpmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=gZ5cB+G6rz6PNGswVTOyGeRilS2e2itBPpnaKghVI+s=;
	b=FD6MiY9RDRA6JzeinZCeyAOEkDJorbMPoL8Z6H1/T0IT/e1nKis0zm6fM1/3BCmiNPov
	 UeE0EZ2Rvd50tVkjLowoRj7A7howGkDnbjNbQ9tnyf62DBKy3oqMqfMYSPhfDc83mX7Vm
	 ntkgIb9WrFbj+9Qe55KwB7mUqhjdqfx4BIn92IS6VSugPL6ihsofgvQIi/Gw+g/y1pZJi
	 Ij3EZvLdvMoVGWG7FFxXgUbwyJJ5VghX4wbwRU6LqYxInlgKfWxzfVaWwr4n5XC+Pk434
	 UsTMbLMLseVkOPEATpObkMJmu6leiPa9XSLcEXsVxNAwWm2Ku7se5J4SgJNKtnlakzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9mZVq3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B15A606A31D;
	Wed,  9 Dec 2026 19:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9mZVq3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236561F00936;
	Wed,  9 Dec 2026 19:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846322;
	bh=gZ5cB+G6rz6PNGswVTOyGeRilS2e2itBPpnaKghVI+s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Q9mZVq3d4Hs53LwAR2Bc/tJTYO2PmB4cFV9J1T/1Snjpbd6LsQrnCuOzu7YHISpI0
	 1+CX06OSZbOhogfgEOJ3F+WaMMqa+2c45g0MQ7oR7tmdrFb4nJVUDKBZdV7fFrrc6F
	 3Ti9Ll//dAtViybn9DeDowXbF8ZeLYNL3IhOG9vLRIXLn9+m6BQmmPMn+izGGMSkjU
	 /gdveABGrqyt92kUaCicsQuu1bxWyH4ab8HJkzoCSs2/7CdFhsKNsu0CbIHnz2ttt3
	 vVlv1xnSYDFb9OPtS9pXjFczlC8U0nCUddW8UAHC3vfkHylK4BoRgaogMjAK9ve5l4
	 RJ8W01a76l4sg==
From: Thomas Gleixner <tglx@kernel.org>
To: Kris Pan <kris.pan@intel.com>
Cc: Kris Pan <kris.pan@intel.com>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, Peter Zijlstra <peterz@infradead.org>,
 Frederic Weisbecker <frederic@kernel.org>, Tejun Heo <tj@kernel.org>,
 Waiman Long <longman@redhat.com>, Michal =?utf-8?Q?Koutn=C3=BD?=
 <mkoutny@suse.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 netdev@vger.kernel.org, Radu Rendec <radu@rendec.net>, Joerg Roedel
 <joro@8bytes.org>, Steve Wahl <steve.wahl@hpe.com>, Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Haiyang Zhang
 <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
 <decui@microsoft.com>, David Woodhouse <dwmw2@infradead.org>, Lu Baolu
 <baolu.lu@linux.intel.com>, iommu@lists.linux.dev,
 linux-hyperv@vger.kernel.org
Subject: Re: [RFC PATCH 4/8] x86/apic: Support runtime IRQ isolation
In-Reply-To: <20261208064413.1613273-5-kris.pan@intel.com>
References: <20261208064413.1613273-1-kris.pan@intel.com>
 <20261208064413.1613273-5-kris.pan@intel.com>
Date: Wed, 09 Dec 2026 20:58:39 +0100
Message-ID: <87mrqei5u8.ffs@fw13>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Dec 08 2026 at 14:44, Kris Pan wrote:
> +/*
> + * The isolation policy is evaluated from the descriptor's own irq_data,
> + * the outermost level on the device side: the filterability walk then
> + * follows parent_data to the delivery chip.  x86_vector_activate() runs
> + * with the vector level's irq_data (the root; its parent_data is NULL), so
> + * a walk from there would only see the vector chip and bypass the
> + * FILTERABLE/PASSTHROUGH contract of the intermediate domains.
> + */
> +static struct irq_data *irq_isolation_policy_data(struct irq_data *irqd)
> +{
> +	struct irq_desc *desc = irq_data_to_desc(irqd);
> +
> +	return desc ? &desc->irq_data : irqd;
> +}

<SNIP> Several pages of incomprehensible copy & pasta </SNIP>

This is yet another variant of the same now duct taped into the vector
management code. Again, this isolation decision is not as convoluted as
you are trying to make it and the vector management can simply be
reworked to use the _ONE_ function in the core code which handles this.

But let's go back to the first sentence in your change log:

> x86_vector_activate() allocates an initial APIC vector before
> irq_setup_affinity() runs, so the initial target can be a runtime
> isolated CPU even though later affinity updates are filtered.

That's not a complete problem description. That comes way later after
you elaborated on WHAT your code is doing:

> A re-activation which has to move the vector because its previous
> target is now isolated schedules the cleanup of the old vector itself.

Re-activation only happens when the vector was reserved and that needs
zero vector cleanup.

> Activation runs while the interrupt is shut down, so no interrupt can

I assume you mean setup_affinity() which runs before startup.

> arrive on the old vector to complete the move from its ack path, and
> the interrupt-remapping chips do not run their set_affinity wrapper

What is a set_affinity wrapper?

Can you please use proper and established technical terms and not some
made up wording which just provides a source of confusion.

> either; the old vector would otherwise leak and leave every later
> set_affinity at -EBUSY.

The interrupt startup code does:

	activate()
        if (pre_startup)
        	setup_affinity()
        startup()

So the obvious solution for that is provide a new activate callback
variant which takes a cpumask argument and then the whole pre_startup
set_affinity dance can be skipped. That needs some thoughts design wise,
but that's absolutely not rocket science.

There is one case remaining which is not covered by that. The case of
non-maskable PCI/MSI interrupts. Those get vector(s) assigned when the
interrupt is allocated (they can't use reservation mode). That's way
_before_ request_irq() happens. That's only relevant without interrupt
remapping and for a start this can be ignored because that hardware
design fail is not worth it to overcomplicate the whole mechanism.

There are solutions to that problem, but that's a topic once the basic
design for sane interrupt controllers is agreed on and the basic
infrastructure is in place and working.

Now let's look at the case which needs this flag insanity:

> The Hyper-V synthetic IOAPIC chip is not a pure forwarder:
> hyperv_ir_set_affinity() only accepts CPUs in ioapic_max_cpumask,
> i.e. 8-bit APIC IDs, and the isolation fallback can relocate an
> automatic request outside that range, so it is deliberately left
> unmarked and its chain stays unfiltered.

So there is _ONE_ chip in the x86 universe for which this does not work
and therefore you want to introduce two nonsensical flags and loops to
retrieve them all over the place?

But your argument about the isolation fallback is non-sensical.

If the last fallback provides a CPU mask outside that range, then the
callback returns -EINVAL. So why can't this isolation muck deal with it?
You simply can ignore it when the last fallback returns -EINVAL and
leave the interrupt where it is. That's not any different from the last
fallback failing with -ENOSPC on some other domain.

This whole thing is best effort, so there is no guarantee for full
isolation under all circumstances and the sysadmin/orchestrator better
knows about the constraints of the system this is running on and plans
for such restrictions, whether it's the limited CPU range or vector
exhaustion. That's not a kernel problem. The kernel manages resources
and rejects or ignores attempts from user space to do invalid placement
or resource exhaustion. When user space makes an inconsistent request,
which can be partially granted under the given constraints of a system
then user space can keep the pieces.

That said this whole series wants to be put aside and this all needs to
be redone from scratch.

  1) Fix the existing problems first
  
     Such patch[es] can go into the tree immediately

  2) Solve the affinity state problem with a state member in the irq
     descriptor as I outlined before.

     This does not introduce any new things, it just consolidates this
     mechanism in a sensible way.

  3) Rework the core code so that it takes a 'mode' argument in the
     innermost function, i.e. irq_do_set_affinity(), and apply the state
     change on success depending on state and mode.

  4) Provide a config switch that depends on hierarchical interrupt
     domains and can be selected by architectures once they vetted their
     interrupt chips.

  5) Add a static key which can enable/disable the whole mechanism

  6) Come up with a sensible algorithm for applying the isolation mask
     which does not end up in massive runtime loops with interrupts
     disabled in the worst case within an interrupt handler.

  7) Integrate it into irq_do_set_affinity() and only there

  8) Come up with a sensible solution for activate_with_affinity() which
     is opt-in for domains which need it like the x86 vector domain and
     the child domains depending on it.

  9) Enable it on x86

Add the details I forgot and the issues which come up when you do a
proper design, refactoring and integration at the appropriate place.

Some thoughts about #6:

The whole loop and multiple fallback aproach can be avoided completely
on sane architectures which do not have a vector space constraint like
x86 and loongson, which decided to re-implement the same design decades
after everyone knew that it's doomed.

Any sane architecture has a large enough freely routable vector space
and therefore no limitations on the target CPU.

This whole maze of isolation mask fiddling functions, which cannot even
handle this hyper-v IO/APIC restriction sanely, is only therefore
only relevant for two architectures.

So the obvious question is whether these two architectures can expose
information which helps to implify this?

Both use the generic matric allocator to manage their vector space. The
matrix allocator has obviously valuable information, which is not
exposed to the interrupt domains today. That information is held mostly
in per CPU data.

The most important information is which CPUs have vector space
available. It's easy enough to keep track of that in a cpumask in the
matrix allocator and expose that through the vector domain in some
way. The exposure is the problematic part due to locking but that's
solvable.

With that the selection mechanism for non-managed interrupts becomes:

     av_mask = vector_available_mask & hk_mask

     if not empty(av_mask)

        result = requested_mask & av_mask
        if not empty(result)
           return result

        // Let the vector domain sort it out
        return av_mask   

    else
    
        return requested_mask

No loops, no node handling, no widening or whatever. It's a simple and
straight forward cpumask check.

No?

Thanks,

        tglx

     

     
