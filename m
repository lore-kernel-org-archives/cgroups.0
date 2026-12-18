Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559164;
	b=LxzjO2e+n9CtAE/XzWl3xrCQludPgSLON5HKIxmE/fTg7B+JxBfq0JoiQmZ5HUTHhymJ
	 6GVwnvKgcA+vLlXClNOoitVzcM6Q86x9+Y2uuR3yi9AldGXmLGmjTAM3fY+x/EiTigV79
	 AKzS4QuQiYo6LQWFpuUFbWpMVjrm9e71aq/4AGaXlVaywl5NnDeJ9LZTmaLih60kQR6hZ
	 K/xRMDZc9lzoeaK7I5OXJjXnUOe78pqf5CFxOHfiO0trHqfq0GYgXdrqvlw8ViTUGJNk/
	 cu5Ifs3Jo8Ty/E501tI8zl9FTl0w8WOsRF75PburtUnP/FHW+6XymsJa+ORXX67pb+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559164;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OipCyECBZt0+T40P8kq3Bnmsbmsh4eGK2acedVmOnGQ=;
	b=LjSJLMe6ap6UOtv64HW1pD/ohG2kv0oVrKGi0j8AjWkre5KBdZouUbomz7hqbEOlMI7v
	 SrOXfXciIn98czfnH3C6aE+ACYzzrv7VZ0Ma30trvStcOQqArJ6+QKEOxDsBmaf/sMqM2
	 /aM1IGnQ/VnFYfjm6hkdJFDbXtCJs0+0wUWJI7FKWl2v6HBAmTnNdml7COPPpoOhSgaa1
	 PWk4NIVQ7AMInYMx7AnBudfKpS2m9+/V04wNmqtU7XnA1DT8j/nQsGAqXPGYgVEgWXprO
	 fqT37yHzgeyMyym8JqGI2A2qSiUYBgHsbcYJEfsepERMak76oyFDCNg+hHR83OeasXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MwpV8XaX;
	arc=none smtp.remote-ip=95.215.58.43
Received: from mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0B5606A6BA
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 01:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0B5606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MwpV8XaX
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cNXopRzovQOw4QoG9sDMMy7lOmZONCy8k8ORbe7cNVU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797559160; v=1; x=1798163960;
 b=MwpV8XaXU40qnlYCKN1I7DNAvn2o8yoaT2ZXo5/URd9lXFlcylV/hkUL/+tjdb/49BpBlJP1
 6HIGEgheGCcKJWqfaZMg0mPMZbxoKoNhS8RVLN0tqG5S+vY69dEB8aE73dN+7nPlSp/zP4n6N18
 Bye/JcbSleTtCszoUsB4Rch0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0f1b6376a08627e4;
	Fri, 18 Dec 2026 01:59:20 +0000
X-Mizu-Trace-ID: 0f1b6376a08627e4
X-Migadu-Flow: FLOW_OUT
Message-ID: <f48cbcc0-da3f-4a9d-9695-96a20acc667d@linux.dev>
Date: Fri, 18 Dec 2026 09:59:15 +0800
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
Subject: Re: [PATCH v10 00/14] cpuset: rework local partition logic
To: Waiman Long <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261212102341.44275-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 6:23 PM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> This is v10 of the cpuset local partition rework [1], which I started
> while at Huawei and am now continuing at Xiaomi. Since v4, the fixes and
> preparatory changes at the start of the series have been posted
> separately, last as [2], and merged into cgroup. This version is based
> on cgroup/for-7.5 and only has the part that consolidates the partition
> state changes into common helpers, the remaining parts will follow.
> 
> The partition state of a cpuset is currently changed in many places, and
> local and remote partitions are handled by different code.
> update_parent_effective_cpumask() alone handles five partcmd_* commands
> for local partitions, while the remote partition helpers open code the
> same updates of partition_root_state, prs_err, effective_xcpus,
> subpartitions_cpus and isolated_cpus.
> 
> The idea is to have one set of common helpers to enable, disable and
> update a partition. Local and remote partitions only do their own
> validation and then call these helpers, and all partition related
> state is set or changed only inside them. After this series:
> 
>       update_prstate()        update_cpumask()
>       update_cpumasks_hier()  cpuset_hotplug_update_tasks()
>                            |
>            +---------------+---------------+
>            |                               |
>            v                               v
>    +-------------------+         +--------------------+
>    |  local partition  |         |  remote partition  |
>    |                   |         |                    |
>    | validate_local_   |         | remote_partition_  |
>    |     partition()   |         |     enable()       |
>    | local_partition_  |         | remote_cpus_       |
>    |     enable()      |         |     update()       |
>    |     update()      |         |                    |
>    +-------------------+         +--------------------+
>            |                               |
>            +---------------+---------------+
>                            |
>                            v
>    +------------------------------------------------+
>    |  partition_enable()                            |
>    |  partition_disable()                           |
>    |  partition_update()                            |
>    +------------------------------------------------+
>                            |
>                            |  partition state, only changed here
>                            v
>    +------------------------------------------------+
>    |  cpuset:  partition_root_state, prs_err,       |
>    |           remote_partition, effective_xcpus,   |
>    |           exclusive_cpus                       |
>    |  global:  subpartitions_cpus, isolated_cpus    |
>    +------------------------------------------------+
> 
>    partition_enable()  - make a cpuset a valid partition root, or switch
>                          a valid partition between root and isolated
>    partition_disable() - make a partition a member or invalid, give its
>                          CPUs back to the parent and propagate the change
>    partition_update()  - update the exclusive CPUs of a valid partition
> 
> A partition is disabled with partition_disable() directly, for both
> local and remote partitions, as giving the CPUs back to the parent needs
> no partition specific handling.
> 
> With this, every caller follows the same pattern (validate, then
> enable/disable/update), and it is much easier to see where and why a
> partition state changes.
> 
> Patches 1-3 introduce the common helpers and patches 4-6 use them for
> remote partitions. Patches 7-13 add validate_local_partition(),
> local_partition_enable() and local_partition_update() and convert the
> local partition paths, including the hotplug path, to them. Patch 11
> tracks the clearing of subpartitions_cpus in hotplug with a flag, so
> that no partition is revived in the walk after it. Patch 14 removes
> update_parent_effective_cpumask(), the partition_cmd enum and the
> PERR_NOTEXCL error code.
> 
> The series is meant to be functionally equivalent, except that a local
> partition is handled with the same rules on all paths:
> 
>   - A valid local partition updated by its parent or by hotplug is
>     validated with the same checks as on the other paths.
>   - A local partition invalidated by hotplug clears its effective_xcpus
>     like any other invalid partition, and the effective_xcpus of its
>     children follow it.
>   - An invalid local partition is revived with the same rule as a new
>     one. It no longer needs its cpuset.cpus not to overlap with any
>     sibling, and takes the CPUs not used exclusively by its siblings.
>   - The failure reason of an invalid partition is kept more accurately.
>     For example, PERR_CPUSEMPTY of a partition with empty cpuset.cpus
>     and cpuset.cpus.exclusive is no longer overwritten by PERR_INVCPUS
>     when its parent changes.
> 
> The remaining parts of the rework, e.g. validate_remote_partition(),
> removing the partition field updates left outside the helpers and
> simplifying update_prstate(), will be posted as a follow-up series.
> 
> test_cpuset_prs.sh passes with this series applied, with no boot option,
> with isolcpus=10-11 and with nohz_full=8-11.
> 

[...]


Hi all,

Sashiko has reviewed v10, and a few minor changes are needed:

- Patch 13: fix the comment in cpuset_hotplug_update_tasks() on why
   no partition is revived after subpartitions_cpus is cleared.
- Patch 14: remove is_local_partition(), which has no user after
   patch 13.

The other comments do not point to bugs that need to be fixed:

- cpuset_partition_show() reads partition_root_state and prs_err
   without a lock, so a reader may briefly see a stale error reason
   while a partition changes state. This already exists in the base,
   and the final state is always correct. It does not seem worth a
   separate fix, and it will go away with the follow-up series.
- An allocation failure in prstate_housekeeping_conflict() is
   reported as PERR_HKEEPING. This is how the check works in the base,
   and the series only reuses it on hotplug. The allocation is a small
   GFP_KERNEL one, which is very unlikely to fail.
- A partition may be validated twice, or notified twice, on some
   paths. Both give the same result as doing it once. They will be
   cleaned up in the follow-up series, to keep this one from growing
   too large.

The details are in the replies to each patch. As there is no blocking
issue so far, I'd appreciate it if you could take a look at this
version. I'll fold the changes above and any other comments into the
next version.

-- 
Best regards
Ridong

