Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587857;
	b=dy20BK9l7DsuYQRfvgi8C8s85uaD2KlAioH23R3k/ZVZ7ODuRAVfEusHpmsz0KdbF+5m
	 e0Wrl/WUzRGHz2tvXLHOTVBxOcJmPheo3HYVhGTTzd4RmNRFcVFFg8euvTGCYzq2uB/5c
	 P5P8DPozef99daFOj6GnrAMXbtOJtdTA8e+KIzO0UJmBXEgpGS9JR8EudUAbw3+1YzSg2
	 DTjy4KRGIyWqRp01W2NsHbByxLbR0xvMJWHi25Ecj1ldnCSn1ergFdUyQOqOG6p2NxFpT
	 hRL1LzwAi51SFLgfp+zRHPZMgkRKI/LtgeLVw34WYS7204pNZSg7qpWZSEtXqKiNxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587857;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2FTxSGiNuACzQGG85Wt0njM0Ahfvr8YXjYzItKv40RU=;
	b=HWuBqRlEZMj/UdvTEVjpMqTgb9gVV7foMX/j40C8VTjvgdU0Iit5aG0v39He6n4+0uJC
	 z4+SG1ZIKLH3Q5qcndpbYNqvX1WMB5USAGm1BrYc3svj8jjQlQdi543LQ5x+VdG7BxDn2
	 eigGnN7r3ekr3iEk9qMYG0CdwtDH8qS2VMgQMursoS+1CHYlr9LDVdWt9YfCZ3Q/3+Wmr
	 jTB4omIG1bRP2mxUCew6azEsT/xbCJSzDNaEL5xnrWJ29uAN5dImbQhB1tVp1IAVtvBwD
	 Rvm4yEOfOVE6hu9Pu4ezQzhptP2VyEnaZud+Mb9ojEs7FVi6MpwIzutvaS4o7X5+WgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kecyaKmB;
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85900606A680
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 09:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85900606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kecyaKmB
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vDOmVFMcoLslSIC3kk8krG0NJqeAygczHZqgbi5nVaI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797587854; v=1; x=1798192654;
 b=kecyaKmByc0DpJkuung4IQF8Ybvy/YPIgXnHJAyKLACwJ+oUOTCi5RPFEsL0IF9i6UVOy/K8
 EYmi5W6XebfeCjA3hv3bzpUGbke0IAfJB+1LC4eNYf8hIv/+acccX5nXyrDH4SlVX0bbzEo/eL2
 R0Eodf8V9lz/Pzuz4BejVaPI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bcd177cfa433142f;
	Fri, 18 Dec 2026 09:57:34 +0000
X-Mizu-Trace-ID: bcd177cfa433142f
X-Migadu-Flow: FLOW_OUT
Message-ID: <37df1b6d-3c41-4623-8c40-a7ad66ba302f@linux.dev>
Date: Fri, 18 Dec 2026 17:57:27 +0800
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
Subject: Re: [PATCH cgroup/for-7.4-fixes] cgroup/cpuset: Handle the mm of a
 thread group whose leader has exited
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>, Jonathan Corbet <corbet@lwn.net>,
 Waiman Long <longman@redhat.com>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Zefan Li <lizefan@huawei.com>,
 cgroups@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
References: <20261212130049.185644-1-ridong.chen@linux.dev>
 <560b68c4f0a15a93bbaf7f2db4e91429@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <560b68c4f0a15a93bbaf7f2db4e91429@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:55 AM, Tejun Heo wrote:
> Hello, Ridong.
> 
> On Sat, Dec 12, 2026 at 09:00:49PM +0800, Ridong Chen wrote:
>> Add task_is_mm_owner() to choose the thread that handles the mm, which
>> is the leader if it is alive, or the first live thread with an mm in the
>> thread group otherwise.
> 
> The following patchset makes cgroup track which cgroups a process belongs
> to on its own, so that a process whose leader has exited is found where
> its threads are:
> 
>    https://lore.kernel.org/r/20261215205342.1042564-1-tj@kernel.org
> 
> It adds css_proc_iter, which walks the processes of a css and visits each
> once whether its leader is alive or not. Can you take a look and see
> whether handling the mm through it would work for you?
> 
Hi Tejun,

Thanks for the pointer. I looked at whether the mm can be handled
through css_proc_iter.

For cpuset_update_tasks_nodemask(), it works for the mm part: walk the
processes, and for each one find a live thread with the mm through
find_lock_task_mm(), as the memcg OOM scan does in patch 11. The
leader from signal_get_leader() may have exited with a NULL mm, so the
iterator alone isn't enough, but with find_lock_task_mm() each process
is handled once and task_is_mm_owner() isn't needed there. The
per-task nodemask update still needs the task walk. In a threaded
subtree, processes belong to the thread root, so the walk finds no
process in a threaded cgroup below it.

For the attach path, cpuset_attach_task() works on the tasks being
migrated in the taskset rather than walking the cgroup, so
css_proc_iter doesn't apply there, and task_is_mm_owner() is still
needed to pick the thread which handles the mm.

So css_proc_iter can cover the nodemask path, but not the attach path.
As the fix is meant for stable, would it be fine to keep it as is and
convert cpuset_update_tasks_nodemask() to css_proc_iter after your
series lands?

-- 
Best regards
Ridong

