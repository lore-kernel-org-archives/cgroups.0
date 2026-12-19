Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673096;
	b=RzLBWKI9ZAHA5uoFjvqhO0odjs7HIHZhVdtds9zZdeIaXfi813uRlmyjViBs3NTpCJ+m
	 pWKVVwMsnab680nCDDNDcLMDw5Hq5idjIjE/tALYX50zhJfG0v4KA/EUgqihn0PAznaej
	 IEe8E3yw4OIrRo4zb7D7xeRXdhpHBj3MJw+A+X6pYFvBX0qI3EYOWWGTIvRaBBnTxYGsx
	 8PH3VT/1T5mwO8VqosBknHoMXtn+7POy2MmVealVZ6xTCTqOi0yRa1gIhyr8AtUe0ZCdG
	 g+ZBlFbesyadmD05g45fha5KfMuhnQQ2GYUew+1agUlcs8TesBx6oj1OAqowG4UigpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673096;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DoG3B6zHXh43AzsPhjCsrf6OLCRpDwrXus+7Z/MBpqQ=;
	b=x8JIG+fz8hn3ep8/OwBpzHyVYJMLHudt2vtl3mOsIq93osvY4ZArBBa7vVNukjvAzb5W
	 Sihtyv6fXaIEJ/9ZuGS5we9pRaL9/LaiVuwHbakD3aAJ6cXUAiSmMRC8a/2zi2JST+YIm
	 /afwzONApFpPCxziKLR2idPcen8sPmVe3pLC/bvELMaNfQaq3Zf0pUyU/fU1YYu39Unwn
	 gc+WuMprB53lflMIz0YVJpfk6CTOxcu6ebky4ocav5rGDSbeswXoFJIBD7dUN7q8+sIb0
	 akxCh8Zss2kVp8rruUEsDtu99ZgoaLDizhw7UEwboKiXpdw3ivwaZvm2bK4K+gXD9GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AxQd6SXC;
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54B8606A32F
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 09:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AxQd6SXC
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uAhdvPa4wALrv8CVLiucZRUYHD10hU/AUwziqXlqhFI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797673092; v=1; x=1798277892;
 b=AxQd6SXCCS0x5O84k/PT+0y/cH2micgjq/cL27uE5mIfsyo7T7ljgykXU+Xhq4zC1cwQ6WAp
 6aeFHwKZ0cWrDotANTcuSRFFOQA0yPP9IEcHqPxd3J0kM3yd8hUpmTWowXjn5rvkrg2d9XDCUtW
 4/IEwf5NcHJCYq7Rat3GHHhE=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9281ac00f14745bd;
	Sat, 19 Dec 2026 09:38:12 +0000
X-Mizu-Trace-ID: 9281ac00f14745bd
X-Migadu-Flow: FLOW_OUT
Message-ID: <6e60684d-efbb-42c1-b45e-c292062a38a9@linux.dev>
Date: Sat, 19 Dec 2026 17:38:08 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] cgroup/cpuset: Serialize partition reset against
 writers
To: gregory.herrero@oracle.com, cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
 peterz@infradead.org
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
 <20261218194531.43814-2-gregory.herrero@oracle.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261218194531.43814-2-gregory.herrero@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/19/2026 3:45 AM, gregory.herrero@oracle.com wrote:
> From: Gregory Herrero <gregory.herrero@oracle.com>
> 
> Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
> partition and dying one") moved partition cleanup to css_killed().
> cpuset_css_killed() resets the partition and releases cpuset_mutex
> before cgroup core sets CSS_DYING.
> 
> A write to cpuset.cpus.partition can acquire cpuset_mutex in that
> window and promote the dying cpuset back to a partition root. The
> offline callback no longer resets the partition, so its CPUs can
> remain reserved after rmdir() returns.
> 
> Set a cpuset-private CS_DYING bit after the reset and before releasing
> cpuset_mutex. Writers check it under the same mutex through
> is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
> the traversal can select a cpuset before teardown and acquire the
> mutex afterward.
> 
> OpenAI Codex assisted with the patch, changelog and race test.
> Sashiko suggested tracking the dying state in cpuset's own flags.
> 
> Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition and dying one")
> Cc: stable@vger.kernel.org
> Reviewed-by: Waiman Long <longman@redhat.com>
> Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
Hi Waiman, Gregory,

While reviewing patch 2, I went back to commit a22b3d54de94
("cgroup/cpuset: Fix race between newly created partition and dying
one") to see why the partition reset was moved to css_killed(). My
understanding of the original race:

     rmdir A (partition, owns CPUs 2-3)      write B/cpuset.cpus.partition
     ----------------------------------      -----------------------------
     kill_css(A)
       A no longer counts as online
     rmdir returns
       (CPUs 2-3 still in subpartitions_cpus
        and maybe isolated_cpus)
                                             update_prstate(B, PRS_ROOT)
                                               sibling scan skips dying A
                                               -> B takes CPUs 2-3
     ... RCU grace period ...
     cpuset_css_offline(A)
       update_prstate(A, 0)
         removes CPUs 2-3 from
         subpartitions_cpus/isolated_cpus,
         although B now owns them
                                             later: WARN in
                                             remote_partition_disable(),
                                             subpartitions_cpus is empty

The root problem is that B is allowed to become a partition with CPUs
that are still allocated to another partition. a22b3d54de94 avoided it
by resetting A earlier, from css_killed(). That left a window between
css_killed() and CSS_DYING, so this series now adds CS_DYING and a
recheck in hotplug to close it. Each fix adds more state to track.

I think the check belongs to partition enablement instead: enabling a
partition should fail if the requested CPUs overlap subpartitions_cpus
or isolated_cpus, i.e. CPUs still owned by another partition, dying or
not. For a nested local partition, the equivalent condition is that the
requested active CPUs are still in the parent's effective_cpus.
update_parent_effective_cpumask() already WARNs when that does not
hold, so it could return PERR_NOCPUS instead.

With that check, the reset can go back to cpuset_css_offline(), and
cpuset no longer needs cpuset_css_killed() or CS_DYING. A write that
slips in before CSS_DYING is set is undone by the reset in
css_offline().

We should not keep making this code more complex. Every new state and
callback ordering we depend on is another place where a timing issue
can hide, as this series shows. Moving cpuset off css_killed() also
leaves the freezer as its only user. If the freezer can be handled
another way, the css_killed() hook could be removed from cgroup core
as well, which would simplify the framework.

The cost is that creating a partition right after removing one that
used the same CPUs fails with "CPUs busy" until the dying cpuset is
offlined. That window is an RCU grace period and the failure is
reported in cpuset.cpus.partition, so I think it is acceptable compared
to the extra state we carry now.

What do you think? If this sounds reasonable, I can prepare a patch on
top of Gregory's patch 1.

-- 
Best regards
Ridong

