Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763507;
	b=IsqJoW9heFUnPhbzDtt7zKkmhubl6HStGYgja6S0he99VT0nkxUC+oOygaHF1DkhCbY2
	 T6c4EhuQsRJCSsOP2+1tyw7QwDFQLv27GY90yQ5Zldce9FkEaLTauHn4GVIa2CXNkZods
	 qQQ3vjwoJV+26l9F3AYKbtaAWmONhmbmal7cEamj3hSKe4GR+T+l7UhMJXiqTAuinnCHn
	 TH40z6NH/n2cJ7KlrtRf2DZ/7RalzloMBdWheOxzgVNd3Cd8Ci5cUBf31aUhhwV71KzGx
	 zL9WlmyLXNxs8lm0FVZYppBDP4qulmhFuf4c6SmPXH5AbL+7cz07aTlONHTCHAXEjeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=7dqx5+4uWcHnRsGlgFRUOaj3I/ybYrFulIA6O1sEpok=;
	b=CKkgN0Mz/EWFS6VMR1YNmARhrfviZpqfdm3/YALXnyf6eUJjZyiiEjhGoNM3PV5XfAsE
	 wb3evI9i2bHteD+gSVlKg+zy7Ri8mrI2NKrHLaDGZ4AZoC3fGPocUTTnsIOsGLwzBysdt
	 zxy3VCkw3j+WCSJGmv+NI63zdBSxGtMGnVTeLFFBq4DABgnBxFsc4NrbmWqcux3weBXvD
	 7Kg0MenMKOT4lgSiobvOoQQMZlZO1dYlmgH9nZI+17ouxFn5/JuphO6/ZyDqJakkNqqt0
	 OqYU+rXnZO500CzkXGeEDBG3K82pIMP2oX7V42MIOa+Kz0j74kRM/WusRxPoEFNZcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYivfhVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2C3606A33B;
	Tue,  8 Dec 2026 20:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYivfhVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2DB51F0092B;
	Tue,  8 Dec 2026 20:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763506;
	bh=7dqx5+4uWcHnRsGlgFRUOaj3I/ybYrFulIA6O1sEpok=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=nYivfhVbDUxCUHRkUtOGmsxum0XDsVwVnFRVWxR3LL5Ee1n7blDf6rJV5xJg8VzzM
	 k9qxCTZ2tJOs0u4mMjfH9RRjNQbkTzzt0i7+6++BzLhLEOyDqXeVdmC1aBeKwVE6As
	 RGAR+1cdQbqKJu6t0Y/OtzXWeIkQE89xRwFl1YKaFYTBzlDUR/GCbp1Q+RQcPqWgUb
	 ytJ9PG+Bj5DOQMdPq4WfhWrjq82zgPUV1Vgv73DAsDl/I8dObW80WdGnIykb5JfQA6
	 nJbRy+Y5hCjDpPmEa3zePb3361q4mLlThCVWNOFAI0kNqJtSKPtDrKFV2lvOqX5GLj
	 UagcP1/N4eWhA==
From: Thomas Gleixner <tglx@kernel.org>
To: Kris Pan <kris.pan@intel.com>
Cc: Kris Pan <kris.pan@intel.com>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, Peter Zijlstra <peterz@infradead.org>,
 Frederic Weisbecker <frederic@kernel.org>, Tejun Heo <tj@kernel.org>,
 Waiman Long <longman@redhat.com>, Michal =?utf-8?Q?Koutn=C3=BD?=
 <mkoutny@suse.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 netdev@vger.kernel.org, Radu Rendec <radu@rendec.net>
Subject: Re: [RFC PATCH 2/8] genirq: Track automatic vs. explicit affinity
 provenance
In-Reply-To: <20261208064413.1613273-3-kris.pan@intel.com>
References: <20261208064413.1613273-1-kris.pan@intel.com>
 <20261208064413.1613273-3-kris.pan@intel.com>
Date: Tue, 08 Dec 2026 21:58:22 +0100
Message-ID: <87v753ij69.ffs@fw13>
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

This patch does too many things at once and is unreviewable. As I
skimmed through it I give you a few comments and I have questions about
the overall design or the lack of it.

> diff --git a/kernel/irq/cpuhotplug.c b/kernel/irq/cpuhotplug.c
> index cd5689e383b00..55da84041d991 100644
> --- a/kernel/irq/cpuhotplug.c
> +++ b/kernel/irq/cpuhotplug.c
> @@ -56,6 +56,9 @@ static bool migrate_one_irq(struct irq_desc *desc)
>  	struct irq_chip *chip = irq_data_get_irq_chip(d);
>  	bool maskchip = !irq_can_move_pcntxt(d) && !irqd_irq_masked(d);
>  	const struct cpumask *affinity;
> +	bool was_auto = irq_affinity_is_auto(desc);
> +	bool had_set = irqd_has_set(d, IRQD_AFFINITY_SET);
> +	bool provenance = false;
>  	bool brokeaff = false;
>  	int err;
>  
> @@ -122,6 +125,19 @@ static bool migrate_one_irq(struct irq_desc *desc)
>  		}
>  		affinity = cpu_online_mask;
>  		brokeaff = true;
> +		/*
> +		 * The kernel replaces the request with the online mask, so
> +		 * the recorded mask is no longer the administrator's pin.
> +		 * Record the placement as automatic, exactly like
> +		 * irq_setup_affinity() does for a request which lost every
> +		 * online target; otherwise a later isolation filter treats
> +		 * the rewritten mask as an explicit request and can program
> +		 * a runtime-isolated CPU while a housekeeping CPU is
> +		 * online.
> +		 */
> +		irqd_clear(d, IRQD_AFFINITY_SET);
> +		irq_affinity_set_auto(desc);
> +		provenance = true;
>  	}
>  	/*
>  	 * Do not set the force argument of irq_do_set_affinity() as this
> @@ -142,6 +158,11 @@ static bool migrate_one_irq(struct irq_desc *desc)
>  
>  		affinity = cpu_online_mask;
>  		brokeaff = true;
> +		if (!provenance) {
> +			irqd_clear(d, IRQD_AFFINITY_SET);
> +			irq_affinity_set_auto(desc);
> +			provenance = true;
> +		}
>  
>  		err = irq_do_set_affinity(d, affinity, false);
>  	}
> @@ -150,6 +171,12 @@ static bool migrate_one_irq(struct irq_desc *desc)
>  		pr_warn_ratelimited("IRQ%u: set affinity failed(%d).\n",
>  				    d->irq, err);
>  		brokeaff = false;
> +		if (provenance) {
> +			if (had_set)
> +				irqd_set(d, IRQD_AFFINITY_SET);
> +			if (!was_auto)
> +				irq_affinity_clr_auto(desc);
> +		}

That's the best you could come up with?

1) Clearing the IRQD_AFFINITY_SET bit is required for consistency
   independent of this. So this want's to be split out into a standalone
   patch.

2) This whole provenance dance is tasteless hackery

   I assume you want the flags cleared for irq_do_set_affinity(), but
   you can simply expand that function with a 'mode' argument which
   tells it what to do.

   Then none of this nonsense is required and irq_do_set_affinity() can
   update the flags on success.

3) The extra state bit handling is even more tasteless

   Interrupts can have the following affinity states:

        - AUTO
        - SET
        - MANAGED

   Which all are involved in this magic. So it's actually about three
   bits which need to be looked at.

   IRQD_AFFINITY_SET has no reason to exist in irq_data. There is a
   single user in tree (arch/mips/bcm63xx/irq.c) which reads it for the
   completely wrong reasons. That's trivial enough to fix. Nothing uses
   the setter (the code which used to use both was removed years ago).
   The rest is just debugfs output and that's irrelevant and no stable
   ABI.

   The managed bit has to stay there, but that's a setup only assignment.

   So the obvious solution is to add a 'affinity_state' member to struct
   irq_desc and store the state in it. Then all of this operates on a
   single state storage which avoids the complete provenance hack
   because irq_do_set_affinity() can operate on the provided mode for
   selecting a CPU and then do:

           desc->aff_state = new_state;
   
   _AFTER_ the affinity was updated successfully.

> @@ -536,6 +537,14 @@ static int alloc_descs(unsigned int start, unsigned int cnt, int node,
>  		desc = alloc_desc(start + i, node, flags, mask, owner);
>  		if (!desc)
>  			goto err;
> +		/*
> +		 * A managed interrupt is placed by irq_create_affinity_masks()
> +		 * (MSI or core affinity allocation, not only blk-mq) and does
> +		 * not take part in the runtime isolation filter.  It must not
> +		 * be reported as automatically placed.
> +		 */
> +		if (irqd_affinity_is_managed(&desc->irq_data))
> +			irq_affinity_clr_auto(desc);

It'd be too obvious to do it where the descriptor is initialized, right?

>  		irq_insert_desc(start + i, desc);
>  		irq_sysfs_add(start + i, desc);
>  		irq_add_debugfs_entry(start + i, desc);
> diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
> index ec3ecb0e48cec..ae9eedf6f9664 100644
> --- a/kernel/irq/manage.c
> +++ b/kernel/irq/manage.c
> @@ -452,6 +452,10 @@ int irq_update_affinity_desc(unsigned int irq, struct irq_affinity_desc *affinit
>  		}
>  
>  		cpumask_copy(desc->irq_common_data.affinity, &affinity->mask);
> +		if (!affinity->is_managed)
> +			irq_affinity_set_auto(desc);
> +		else
> +			irq_affinity_clr_auto(desc);

Sigh.

>  		/* Restore the activation state */
>  		if (activated)
> @@ -461,16 +465,58 @@ int irq_update_affinity_desc(unsigned int irq, struct irq_affinity_desc *affinit
>  	return -EINVAL;
>  }
>  
> +enum irq_affinity_origin {
> +	IRQ_AFFINITY_SET_AUTO,
> +	IRQ_AFFINITY_RESTORE_AUTO,
> +	IRQ_AFFINITY_CLEAR_AUTO,
> +};
> +
>  static int __irq_set_affinity(unsigned int irq, const struct cpumask *mask,
> -			      bool force)
> +			      bool force, enum irq_affinity_origin origin)
>  {
>  	struct irq_desc *desc = irq_to_desc(irq);
> +	bool old_auto;
> +	int ret;
>  
>  	if (!desc)
>  		return -EINVAL;
>  
>  	guard(raw_spinlock_irqsave)(&desc->lock);
> -	return irq_set_affinity_locked(irq_desc_get_irq_data(desc), mask, force);
> +	old_auto = irq_affinity_is_auto(desc);
> +	switch (origin) {
> +	case IRQ_AFFINITY_SET_AUTO:
> +		/*
> +		 * Managed interrupts never carry the automatic placement
> +		 * bit: irq_update_affinity_desc() clears it when the
> +		 * descriptor becomes managed, and a driver hint on an
> +		 * MSI-X vector must not set it again.
> +		 */
> +		if (!irqd_affinity_is_managed(&desc->irq_data))
> +			irq_affinity_set_auto(desc);
> +		break;
> +	case IRQ_AFFINITY_RESTORE_AUTO:
> +		/*
> +		 * Leave the provenance alone.  Restoring a recorded
> +		 * automatic placement must not turn an explicit pin which
> +		 * was set in the meantime back into automatic placement:
> +		 * a /proc/irq/N/smp_affinity write stays authoritative
> +		 * across a device reset.  The bit is already set when the
> +		 * placement is still automatic, so there is nothing to do.
> +		 */
> +		break;
> +	case IRQ_AFFINITY_CLEAR_AUTO:
> +		irq_affinity_clr_auto(desc);
> +		break;
> +	}
> +
> +	ret = irq_set_affinity_locked(irq_desc_get_irq_data(desc), mask, force);
> +	if (ret) {
> +		if (old_auto)
> +			irq_affinity_set_auto(desc);
> +		else
> +			irq_affinity_clr_auto(desc);
> +	}

More of the same....

> +	return ret;
>  }
  
> +int irq_restore_affinity_auto(unsigned int irq, const struct cpumask *cpumask)
> +{
> +	return __irq_set_affinity(irq, cpumask, false,
> +				  IRQ_AFFINITY_RESTORE_AUTO);
> +}

Unused function until the networking patch ... So why is this here?

> @@ -628,7 +709,20 @@ int irq_setup_affinity(struct irq_desc *desc)
>  		if (cpumask_intersects(&mask, nodemask))
>  			cpumask_and(&mask, &mask, nodemask);
>  	}
> -	return irq_do_set_affinity(&desc->irq_data, &mask, false);
> +	/*
> +	 * Read IRQD_AFFINITY_SET after the block above: it may have been
> +	 * cleared because the requested targets are offline, in which case
> +	 * this placement is automatic again.
> +	 */
> +	old_auto = irq_affinity_is_auto(desc);
> +	set_auto = !irqd_has_set(&desc->irq_data, IRQD_AFFINITY_SET) &&
> +		   !irqd_affinity_is_managed(&desc->irq_data);
> +	if (set_auto)
> +		irq_affinity_set_auto(desc);
> +	ret = irq_do_set_affinity(&desc->irq_data, &mask, false);
> +	if (ret && set_auto && !old_auto)
> +		irq_affinity_clr_auto(desc);
> +	return ret;

And another instance of the same bit fiddling. At least at this point
you should have started to think about whether your copy & pasta orgy is
the right approach.

The way how something like this is approached is to make an inventory of
the existing mechanism and constrast it to the design goal. Then sit
down and think how the code can be refactored to make this work.

And this refactoring wants to be done in small, reviewable and easy to
understand steps, which at the very end make it easy to integrate the
new functionality. Bonus points when you manage it to make the code
simpler and easier to understand.

Just sprinkling random crap all over the place until it "works" by some
definition of "works" is not cutting it.

Thanks,

        tglx
