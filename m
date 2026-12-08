Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768457;
	b=wJgZ5Lxamx3U13G+5GiydFK4kpKi1FIRNd18XUUl87QOo6UlBUK4SmAXb5Vf/wMdzzvL
	 mGYtI5vgSXPdkNtk2BGl/rdJcAcZ4kecwJcjNTqnIoZ1BbAW3SXGuDybBZdllSAhxlJva
	 jtCBKD+MDH53p4giBiKYmtngOKc/YEEHGiKGUiSIU7RWr8lbL8yqWJC5mlpBiz/VQI3eo
	 LQIf9TJVQx0GrrMj1epRxgXkcle1hkqxLeJ/UJYgsoTBiDmiUjCWqlnAK6xU1lNeP2D+F
	 X4iWQkJUpkm7X/uHDL5DKA/LiwFjSKsgpoHLq1s4xFgq9DOTKEXqTdcOT0jAYhP9T+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=FUuRt6HdR9BuagWogsrIoAwHfMV10tskuH7O5kbPGr8=;
	b=IBeJ6ra2n000Qf4enn5wB6AiSUbQrraLIuhStWWg0RcDcBOYzLpcfwtr3E6kYKugnEXe
	 H/eTip2nD4t5WgcGfxuyoaSqC8HT0t022HvGu/vx3BCHu8Cq85MZQDWEj31INBHUdU5IS
	 ZFrxazJoWzdHJeI7F3X96cs2RQDNKCHhVWPff1SIDQONlSPQBfZi1cUDvZmbZ1tl4iKQu
	 mqgye1U/qMnScUhakGM8fViC7mEo7GlcieqQlX8rhDByoyNv3QFYiMeKByNok+V6EQY9j
	 d5fAXqu0NI9wY/ct5sLrj245a55qEoOL6Fjx68Z3pPgDXIz4znv/yvEHVpRr8gl9mzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmKYHdXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098A2606A31D;
	Tue,  8 Dec 2026 22:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmKYHdXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A5A1F0092B;
	Tue,  8 Dec 2026 22:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768456;
	bh=FUuRt6HdR9BuagWogsrIoAwHfMV10tskuH7O5kbPGr8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TmKYHdXsr6YIYcCPlPQALamqx6LbUOy/y0XnhdOul7k0Q/p4cOnxzbfMz8lN+/pvD
	 JP64y8qiG0olocuuivZ+1ygSZ0AofPBn2EymJQtll0AOuuF42t70BR0wSwwbnS0olW
	 SF9v0c+7ts9h5NX1k/iO2NgppjCmcPowWVqe86lrjrvbyCk331ApWsOd7C6Gsdd66c
	 Wy3dJ7/NUvimYmS9cKMk+t7QzlgM+NRQ4ewLXRa4R1CNQAQuGdgJURF1615vNqPC9y
	 ZDn8gvGw755ka3biQQ1FfWmnRb2ApxyL6WXpyXoGAlpGNQwkoyhm9M3UNPI+nYyOUx
	 DgF5tbT7miDMw==
From: Thomas Gleixner <tglx@kernel.org>
To: Kris Pan <kris.pan@intel.com>
Cc: Kris Pan <kris.pan@intel.com>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, Peter Zijlstra <peterz@infradead.org>,
 Frederic Weisbecker <frederic@kernel.org>, Tejun Heo <tj@kernel.org>,
 Waiman Long <longman@redhat.com>, Michal =?utf-8?Q?Koutn=C3=BD?=
 <mkoutny@suse.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 netdev@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-doc@vger.kernel.org, Marc Zyngier <maz@kernel.org>, Radu Rendec
 <radu@rendec.net>, Valentin Schneider <vschneid@redhat.com>
Subject: Re: [RFC PATCH 3/8] genirq: Filter unmanaged IRQ affinity against
 runtime isolation
In-Reply-To: <20261208064413.1613273-4-kris.pan@intel.com>
References: <20261208064413.1613273-1-kris.pan@intel.com>
 <20261208064413.1613273-4-kris.pan@intel.com>
Date: Tue, 08 Dec 2026 23:20:53 +0100
Message-ID: <87se07ifcq.ffs@fw13>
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
> @@ -569,6 +569,44 @@ struct irq_chip {
>   * IRQCHIP_AFFINITY_PRE_STARTUP:      Default affinity update before startup
>   * IRQCHIP_IMMUTABLE:		      Don't ever change anything in this chip
>   * IRQCHIP_MOVE_DEFERRED:	      Move the interrupt in actual interrupt context
> + * IRQCHIP_AFFINITY_FILTERABLE:       Delivery chip accepts a filtered or
> + *                                    relocated affinity mask instead of the
> + *                                    requested one.  Set it on the level
> + *                                    which programs the delivery target; the
> + *                                    core walks the parent chain from
> + *                                    desc->irq_data and stops there.  Every
> + *                                    forwarding level between the
> + *                                    descriptor and the terminal which
> + *                                    implements .irq_set_affinity must be
> + *                                    PASSTHROUGH, but a level which uses the
> + *                                    generic irq_chip_set_affinity_parent()
> + *                                    helper counts as PASSTHROUGH without a
> + *                                    mark and does not disable filtering.
> + *                                    An unmarked *custom* forwarder on that
> + *                                    path disables filtering for the chain.
> + *                                    A chip which derives
> + *                                    routing from irq_common_data.affinity
> + *                                    must not opt in.  The opt-in also
> + *                                    covers the initial placement: the
> + *                                    activation path must respect the
> + *                                    runtime isolation filter before the
> + *                                    first affinity request runs.
> + * IRQCHIP_AFFINITY_PASSTHROUGH:      Forwarding level above a filterable
> + *                                    delivery chip.  The level programs its
> + *                                    routing state from the mask it is
> + *                                    handed (the IO-APIC route entry, the
> + *                                    IRTE or the MSI message) and never
> + *                                    re-derives the delivery target from
> + *                                    irq_common_data.affinity.  A level
> + *                                    which derives routing from the
> + *                                    preserved request must not carry the
> + *                                    flag.  A level whose
> + *                                    .irq_compose_msi_msg derives the
> + *                                    destination from
> + *                                    irq_common_data.affinity must not carry
> + *                                    it either: composition has to use the
> + *                                    effective affinity or the mask the
> + *                                    level was handed.

I'm all for good comments, but this want's to be in _ONE_ place in
Documentation which explains the low level details and a short
description here.

And to be honest, none of this makes sense to me.

> +#ifdef CONFIG_CPU_ISOLATION
> +/*
> + * Pure policy cores.  @def is irq_default_affinity, @hk the
> + * HK_TYPE_DOMAIN housekeeping mask and @onl cpu_online_mask.  The
> + * wrappers pass the live masks; the KUnit tests pass synthetic ones so
> + * that they need no live cpuset partition.
> + */
> +bool __irq_isolation_select_mask(struct irq_data *data,
> +				 const struct cpumask *src,
> +				 struct cpumask *out,
> +				 const struct cpumask *def,
> +				 const struct cpumask *hk,
> +				 const struct cpumask *onl);
> +bool __irq_isolation_fallback_mask(struct irq_data *data,
> +				   const struct cpumask *src,
> +				   const struct cpumask *def,
> +				   const struct cpumask *hk,
> +				   const struct cpumask *onl,
> +				   struct cpumask *mask);
> +bool __irq_isolation_widen_mask(bool auto_placed, bool full,
> +				const struct cpumask *req,
> +				const struct cpumask *def,
> +				const struct cpumask *hk,
> +				const struct cpumask *onl,
> +				struct cpumask *out);
> +bool irq_isolation_widen_mask(struct irq_desc *desc, bool full,
> +			      const struct cpumask *req, struct cpumask *out);
> +bool irq_isolation_target_valid(struct irq_data *data);

You seriously need FIVE functions for that?

> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Runtime IRQ isolation for cpuset isolated partitions.
> + *
> + * The isolated set is not stored here: the filter derives it from the
> + * housekeeping masks, and irq_do_set_affinity() programs the resulting
> + * mask.
> + */
> +
> +#include <linux/cpumask.h>
> +#include <linux/interrupt.h>
> +#include <linux/irq.h>
> +#include <linux/irqdesc.h>
> +#include <linux/rcupdate.h>
> +#include <linux/sched.h>
> +#include <linux/sched/isolation.h>
> +#include <linux/static_key.h>
> +#include <linux/topology.h>
> +
> +#include "internals.h"
> +
> +static DEFINE_STATIC_KEY_FALSE(irq_isolation_key);
> +
> +bool irq_isolation_active(void)
> +{
> +	return static_branch_unlikely(&irq_isolation_key);
> +}
> +
> +/*
> + * Return true when @mask contains a CPU of @node.  cpumask_of_node() is
> + * cleared for the CPUs of a node when they go offline, so a request which
> + * still covers the node would look empty there and lose its node
> + * preference.  cpu_to_node() stays valid for offline CPUs.

And who cares about offline CPUs here? You can't make an interrupt
affine to an offline CPU.

Q: So what is this function achieving?

A: See below...

> + */
> +static bool irq_isolation_covers_node(const struct cpumask *mask, int node)
> +{
> +	unsigned int cpu;
> +
> +	for_each_cpu_and(cpu, mask, cpu_possible_mask) {
> +		if (cpu_to_node(cpu) == node)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/*

Such a function want's a kernel doc comment which also explains what the
arguments are for

> + * Compute the fallback mask for an auto-placed IRQ.  @src is the requested
> + * mask.  Must never return a boot-time isolcpus=domain CPU.
> + *
> + * The policy cores take every mask as an argument: @def is
> + * irq_default_affinity, @hk the HK_TYPE_DOMAIN housekeeping mask and @onl
> + * cpu_online_mask.  The wrappers pass the live masks under the RCU read
> + * lock which protects them; the KUnit tests pass plain masks and need no
> + * live cpuset partition.

Noboby cares about whether the caller uses RCU or a static mask. The
point is that the caller has to guarantee that the mask is stable. How
that's achieved is a caller problem and not something this function
prescribes.

> + */
> +bool __irq_isolation_fallback_mask(struct irq_data *data,
> +				   const struct cpumask *src,
> +				   const struct cpumask *def,
> +				   const struct cpumask *hk,
> +				   const struct cpumask *onl,
> +				   struct cpumask *mask)

> +{
> +	int node;
> +
> +	cpumask_and(mask, def, hk);
> +	cpumask_and(mask, mask, onl);
> +	if (cpumask_empty(mask))
> +		cpumask_and(mask, hk, onl);
> +	if (cpumask_empty(mask))
> +		return false;
> +
> +	/*
> +	 * Prefer the device node when the request covers it: a request
> +	 * which spans several nodes must not be parked on the lowest
> +	 * numbered one.  A queue which a driver hinted onto another socket
> +	 * does not cover the device node and keeps that hint below.  Walk
> +	 * the nodes the request covers, not its CPUs: a socket-sized
> +	 * request would otherwise repeat the node mask test for every one
> +	 * of its CPUs.

This comment is confusing at best. What has this to do with the driver
and what walks here? Also this socket size request thing is completely
incomprehensible.

The code checks whether

    - the device has a node assigned
    - the isolation mask @src covers that node
    - whether @mask intersects with cpumask_of_node()

So if @src has one CPU in the node, then your magic covers_node()
function returns true and if that CPU is offline then the subsequent
check whether the mask intersects with cpumask_of_node() fails.

And for that bogosity you need a full walk of the possible CPU mask with
interrupts disabled and the descriptor lock held along with a comment
which for that covers() function which makes no sense whatsoever?

Seriously?

> +	 */
> +	node = irq_data_get_node(data);
> +	if (node != NUMA_NO_NODE && irq_isolation_covers_node(src, node) &&
> +	    cpumask_intersects(mask, cpumask_of_node(node))) {
> +		cpumask_and(mask, mask, cpumask_of_node(node));
> +		return true;
> +	}
> +
> +	for_each_online_node(node) {
> +		if (!irq_isolation_covers_node(src, node))
> +			continue;

And then you do the same loop again in the worst case up to the last
node. That's insane. 

> +		if (cpumask_intersects(mask, cpumask_of_node(node))) {
> +			cpumask_and(mask, mask, cpumask_of_node(node));
> +			return true;
> +		}
> +	}
> +
> +	node = irq_data_get_node(data);
> +	if (node != NUMA_NO_NODE) {
> +		const struct cpumask *node_mask = cpumask_of_node(node);
> +
> +		if (cpumask_intersects(mask, node_mask))
> +			cpumask_and(mask, mask, node_mask);
> +	}
> +	return true;



> +}
> +
> +/*
> + * irq_chip_set_affinity_parent() only exists with hierarchical domains.
> + * Keep the test out of the function body so a !CONFIG_IRQ_DOMAIN_HIERARCHY
> + * build does not reference the symbol.

Commenting the obvious is truly helpful.

> + */
> +#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
> +static bool irq_isolation_generic_forwarder(struct irq_chip *chip)
> +{
> +	return chip->irq_set_affinity == irq_chip_set_affinity_parent;
> +}
> +#else
> +static inline bool irq_isolation_generic_forwarder(struct irq_chip *chip)

This code should not even try to support systems which do not have
hierarchical interrupt domains. Those are museum pieces. So this whole
distinction is useless. None of these will ever support cpu isolation
and if they want then they need to get their act together.

> +{
> +	return false;
> +}
> +#endif
> +
> +bool irq_isolation_can_filter(struct irq_data *data)
> +{
> +	/*
> +	 * The flag is owned by the chip which actually routes the
> +	 * interrupt.  A FILTERABLE level is terminal: it owns the delivery
> +	 * target, so the walk stops there; the parent levels beyond it are
> +	 * not part of the affinity decision (an ITS LPI never reaches the
> +	 * GIC level, for example).  Every forwarding level between
> +	 * desc->irq_data and the terminal which implements
> +	 * .irq_set_affinity must be PASSTHROUGH; the generic
> +	 * irq_chip_set_affinity_parent() forwarder counts without a mark
> +	 * and does not disable filtering.  An unmarked *custom* forwarder
> +	 * on that path disables filtering for the chain.  A level which
> +	 * does not implement .irq_set_affinity is not part of the affinity
> +	 * path and is skipped, matching irq_chip_set_affinity_parent().

I really do not understand what these flags are solving.

We have three categories of interrupts in a system:

   1) Per CPU interrupts:	Affinity cannot be changed by isolation

   2) Device interrupts connected to the root domain. They have an
      irq_set_affinity() callback.

   3) Device interrupts behind a demultiplexer. Those are _NOT_
      connected to the root domain. Only the demultiplex interrupt is.

      Most of them do not have a irq_set_affinity() callback. But we
      recently introduced generic infrastructure which allows to
      redirect these interrupts from the demultiplexer to other CPUs.

      Those have an irq_set_affinity() callback which controls the
      target CPU for the redirection IPI.

All irq_set_affinity() callbacks take the supplied mask and either apply
it as multi CPU affinity or pick one suitable CPU out of the mask. If
the request cannot be fulfilled due to vector exhaustion or whatever the
callback returns as says NO.

So what's exactly the problem you are trying to solve?

I'm not going through the rest of these overengineered mask selection
functions. The above fallback thing was already horrible enough.

> diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
> index ae9eedf6f9664..0fdd78243a942 100644
> --- a/kernel/irq/manage.c
> +++ b/kernel/irq/manage.c
> @@ -236,63 +236,118 @@ int irq_do_set_affinity(struct irq_data *data, const struct cpumask *mask, bool
>  	struct cpumask *tmp_mask = this_cpu_ptr(&__tmp_mask);
>  	struct irq_desc *desc = irq_data_to_desc(data);
>  	struct irq_chip *chip = irq_data_get_irq_chip(data);
> -	const struct cpumask  *prog_mask;
> +	const struct cpumask *prog_mask = mask;
>  	int ret;
>  
>  	if (!chip || !chip->irq_set_affinity)
>  		return -EINVAL;
>  
> -	/*
> -	 * If this is a managed interrupt and housekeeping is enabled on
> -	 * it check whether the requested affinity mask intersects with
> -	 * a housekeeping CPU. If so, then remove the isolated CPUs from
> -	 * the mask and just keep the housekeeping CPU(s). This prevents
> -	 * the affinity setter from routing the interrupt to an isolated
> -	 * CPU to avoid that I/O submitted from a housekeeping CPU causes
> -	 * interrupts on an isolated one.
> -	 *
> -	 * If the masks do not intersect or include online CPU(s) then
> -	 * keep the requested mask. The isolated target CPUs are only
> -	 * receiving interrupts when the I/O operation was submitted
> -	 * directly from them.
> -	 *
> -	 * If all housekeeping CPUs in the affinity mask are offline, the
> -	 * interrupt will be migrated by the CPU hotplug code once a
> -	 * housekeeping CPU which belongs to the affinity mask comes
> -	 * online.
> -	 */
> -	if (irqd_affinity_is_managed(data) &&
> -	    housekeeping_enabled(HK_TYPE_MANAGED_IRQ)) {
> -		const struct cpumask *hk_mask;
> -
> -		hk_mask = housekeeping_cpumask(HK_TYPE_MANAGED_IRQ);
> +	if (force) {
> +		/*
> +		 * Preserve the original force-affinity contract: the

What's original here?

< SNIP >

> +			/*
> +			 * The last resort for both provenances: an automatic
> +			 * placement reaches this only when its current target
> +			 * is invalid, and an explicit request is authoritative
> +			 * and loses only the filter.  Hand the online part of
> +			 * the request to the chip even when the interrupt
> +			 * currently runs elsewhere.  The request is recorded as
> +			 * passed, so reset prog_mask to the request before
> +			 * the copy below.

I give up here. This is completely incomprehensible to me.

How hard can it be to find a proper target for an interrupt?

>  	switch (ret) {
>  	case IRQ_SET_MASK_OK:
>  	case IRQ_SET_MASK_OK_DONE:
> -		cpumask_copy(desc->irq_common_data.affinity, mask);
> +		/*
> +		 * An automatic placement records the mask which was
> +		 * programmed: runtime isolation may have subtracted the
> +		 * isolated CPUs or relocated the placement, and the
> +		 * request was only a hint.  An explicit request is
> +		 * authoritative and is recorded as passed.  The keep
> +		 * branch above puts @prog_mask back to @mask, so it keeps
> +		 * the request too.  Copying the recorded mask onto itself
> +		 * is undefined, so only do it when something differs.
> +		 */
> +		if (irq_affinity_is_auto(desc) && prog_mask != mask)
> +			cpumask_copy(desc->irq_common_data.affinity, tmp_mask);
> +		else if (desc->irq_common_data.affinity != mask)

How does this end up being the same pointer?

> +			cpumask_copy(desc->irq_common_data.affinity, mask);


>  		fallthrough;
>  	case IRQ_SET_MASK_OK_NOCOPY:
>  		irq_validate_effective_affinity(data);
> @@ -704,9 +759,40 @@ int irq_setup_affinity(struct irq_desc *desc)
>  
>  	if (node != NUMA_NO_NODE) {
>  		const struct cpumask *nodemask = cpumask_of_node(node);
> +		bool narrow = cpumask_intersects(&mask, nodemask);
>  
> -		/* make sure at least one of the cpus in nodemask is online */
> -		if (cpumask_intersects(&mask, nodemask))
> +		/*
> +		 * Do not truncate an explicit request to the device node
> +		 * when runtime isolation took every CPU of that node the
> +		 * request covers away: the filter drops the isolated CPUs
> +		 * and a request which also covers another node keeps a
> +		 * usable target.  A default placement has no request of
> +		 * its own and is still narrowed, so its fallback keeps the
> +		 * upstream node locality.  An automatic request, including
> +		 * an irq_set_affinity_and_hint() request which carries
> +		 * IRQD_AFFINITY_SET, is narrowed like the default.  Only an
> +		 * explicit pin gets the cross-node exemption.  An unmarked
> +		 * chain does not filter at all and keeps the upstream
> +		 * narrowing.  Boot-time isolcpus=domain CPUs are not in the
> +		 * runtime set and keep it as well.
> +		 */
> +		if (narrow && irq_isolation_active() &&
> +		    irq_isolation_can_filter(&desc->irq_data) &&
> +		    irqd_has_set(&desc->irq_data, IRQD_AFFINITY_SET) &&
> +		    !irq_affinity_is_auto(desc)) {
> +			unsigned int cpu;
> +
> +			narrow = false;
> +			rcu_read_lock();
> +			for_each_cpu_and(cpu, &mask, nodemask) {
> +				if (!housekeeping_runtime_isolated_cpu(cpu)) {
> +					narrow = true;
> +					break;
> +				}
> +			}
> +			rcu_read_unlock();
> +		}
> +		if (narrow)
>  			cpumask_and(&mask, &mask, nodemask);

Why can't this be covered by _ONE_ function which gets a 'requested'
mask and applies the isolation constraints?

This all needs to be refactored and consolidated so that there is one
place which figures it out and not 10 different variants of the same
with slightly different semantics sprinkled all over the place.

Thanks,

        tglx
