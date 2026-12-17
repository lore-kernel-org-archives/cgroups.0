Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492819;
	b=RQR7IXfQUx6obHjkF1xomRimOEBlBr9/Op/zZmbq37h1NvnsYtKDJcgyKCISHriO+XK9
	 qr2Fhkj1YmaO8AuUAlfaam6H9iN2HCYtIngG2m54ILK0/UNgaM7BiKE+lzOkL924NEgi6
	 v3yuRGjvsp2rNPvfakvyTPUuHb5JUkWZqU+n9J5llkYIvIKSNYWrYopX7R+C+zH1a+6c1
	 AJadEkTeABKZ50MTphD2M4e/zW/UVMuq5brmOgx32MuyprNr6OTnmzg1wsaxpFM8jKWah
	 eTsMZpQevUwO+Ek0cgMnrGj0d1m/Zx6j7rQnUUaUwy/UFKtEo2AOosU7SqVTfGYHAFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492819;
	h=DMARC-Filter:DKIM-Signature:To:Subject:Date:Cc:From:In-Reply-To:
	 Content-Type:X-Lms-Return-Path:User-Agent:Content-Transfer-Encoding:
	 Message-Id:Mime-Version:X-Original-From:References;
	bh=cC2gJAl5+Tco6rQicUXHO+WCZGdJp35ILuKmUla3EAs=;
	b=NAYri4bw350ysq03i7uyqsUTtQdwH8hRSTKQkJ4zIR0RWY9/clPMjX+Zv+XfNf5G+0om
	 sOiuMdMMLp97H3QpNweXidq7lFFP4tzUq+zaSRIlTgOXcSlFHKp/kI5HHsHqvGsTcBuUA
	 Hls+VJSeHi0YjU7Vhlm9K+vSljkMlomkzNvPSbZv9t7PbLVmyoKrk671JERCC4mzmrQ8g
	 VQz+h8msKR5RVxdAHb8ShYgZ240IeEO+wv1KSJmbdu4azFl/CWn+KwmCwUOi5Gf9lLpXR
	 zp1/kaAOAUa/I6lnHR8SkhmpGOvJY3JJDAWMkf7m8OaXssV/+Uz2K+i1cUcKgz6Xssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NvDUaTuc;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0F3606A32C
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 07:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NvDUaTuc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797492813; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=cC2gJAl5+Tco6rQicUXHO+WCZGdJp35ILuKmUla3EAs=;
 b=NvDUaTucvobqsW+1K6uA0F5ufeYMHEWOOSeGmqmaKIkueN69V56C85f8w5F4KeMhKhp+2e
 9mjv7fxUlrHfkBlDpdXadKHq5D5HtKq29yTdfZJpObgvcTuCMzVRUl/HnLgZAIyra2W7gA
 GxaKEEPNYE27hff4sKyb0OWdv8RBZgLzUAZ4pvWHDyIOnqMeqPDmtUvvZbI847VLn5EUkh
 FHy+uANA3lDSZDvAKz5P6fFrS4/ASBkKy4FVo/eBu1VBbegCQbUf5KpAJHHeAX+GCIKCNA
 XIT5A7TDobZmVBWqC4FRYgRVpftxDz3srqp7t7loQhKNDUSyORrrIhONcPwonw==
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, <tj@kernel.org>, 
	<hannes@cmpxchg.org>, <mkoutny@suse.com>
Subject: Re: [RFC PATCH 0/6] cgroup/rstat: Scale concurrent cpu.stat reads with per-CPU locks
Date: Thu, 17 Dec 2026 15:33:08 +0800
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>, 
	<memxor@gmail.com>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
In-Reply-To: <DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b23904b+1d0884+vger.kernel.org+zhouchuyi@bytedance.com>
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: 7bit
Message-Id: <e4061512-f4f1-4c7f-a249-16a17c221e80@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
References: <cover.1797406441.git.zhouchuyi@bytedance.com> <DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com>

On 2026-12-17 11:20 a.m., Alexei Starovoitov wrote:
> On Wed, Dec 16, 2026 at 11:15 PM Chuyi Zhou <zhouchuyi@bytedance.com> wrote:
>> Each read of a non-root cpu.stat takes and drops rstat_base_lock for
>> every possible CPU, including CPUs on which no task in the subtree
>> has ever run. Only after taking the lock does the reader check for
>> pending updates to the target subtree on that CPU.
> 
> That's worth fixing, but the series still takes a lock for every CPU.
> In both of your tests a cgroup runs on 4 CPUs out of 240.
> For the other 236 the reader does:
> 
...
> 
>> With 16 readers splitting the files, throughput rose to 23.1 times
>> that of the base kernel. With one reader it fell by 8.7%. A single
> 
> The first test in patch 3 is 27% slower with one reader:
> 1.003 ms -> 1.273 ms.
> 
> Pls run both tests with my diff, with and without cpusets.
> It doesn't help a cgroup that runs on all CPUs.

Hi Alexei,

Thanks for the diff. I tried it. You're
right about the single-reader regression in patch 3. With your diff
one reader takes about a third of the time to scan 48 files and gets
nearly twice the throughput on 1024 cgroups, even without cpusets.

I ran this on the same two-socket, 240-CPU box with the readers
pinned. For the unbound runs I dropped both the cpuset and task
affinity restrictions on the workers. A group could run anywhere,
though it might only run on a few CPUs between reads.

In the first test, each of 48 cgroups ran four busy tasks. With
cpusets, each group had its own four CPUs. The readers divided up
the 48 files and read them about every 100 ms. I took the median
scan time over 20 rounds, then the median of three runs.

   48 cgroups, ms per scan
   Readers                     1        2        4        8       16
   bound    base           1.017    2.803    4.586    4.210    4.015
   bound    diff           0.300    0.445    0.692    1.175    3.854
   unbound  base           1.094    2.819    4.510    4.188    3.935
   unbound  diff           0.341    0.446    0.640    1.148    3.711

In the second test, each of 1024 cgroups had a two-CPU quota and two
threads, each running for about 500 us every 20 ms. The cpusets were
four CPUs picked at random per group. Readers either divided up the
files (split) or each scanned all 1024 in the same order (full).

   1024 cgroups, total reads/s, median of three 3-second runs
   Readers                     1        2        4        8       16
   split  bound    base    32331    14889    10101    10570    11050
   split  bound    diff    63102    28323    30140    26103    19094
   split  unbound  base    31299    14228     9912    10336    10794
   split  unbound  diff    62116    27575    28737    24587    18333
   full   bound    base        -    15220    10274    10807    11290
   full   bound    diff        -    28739    31823    28264    20453
   full   unbound  base        -    14578    10163    10680    11187
   full   unbound  diff        -    28322    30973    27061    20140

At 16 readers the saving on 48 groups drops to 4-6%. With 1024 groups
and the files split 16 ways, your diff still beats the base by about
70%, but those 16 readers together get only 30% of the throughput
of one reader on the same kernel.

I wonder how much of this is the N in your 5 + N. Say A and B have
disjoint cpusets. An update to B on CPU i can still send a reader
of A down the slow path on i. Several readers can see the backlog
before the first one drains it, or catch the flush in progress, and
all queue on rstat_base_lock. I didn't measure how often this happens.

I ran the same tests with patches 1-4. No program was attached to
bpf_rstat_flush() in any test. Patches 1-4 still take rstat_bpf_lock
around each call.

   48 cgroups, ms per scan
   Readers                     1        2        4        8       16
   bound                   1.212    1.319    0.660    0.352    0.197
   unbound                 1.283    1.316    0.667    0.354    0.196

   1024 cgroups, total reads/s
   Readers                     1        2        4        8       16
   split  bound            29416    33711    65302   127851   256243
   split  unbound          28759    33287    65045   128117   256831
   full   bound                -    33952    66063   129488   258589
   full   unbound              -    33409    66095   129434   258376

Patches 1-4 still lose to the base with one reader. On 48 groups
we break even with your diff at about four readers. On 1024 groups
with cpusets, going from one to 16 readers splitting the files
raises throughput from 29k to 256k reads/s with per-CPU locks.
With your diff it falls from 63k to 19k.

At 256k reads/s, 55% of the reads returned the same usage_usec as
the previous read of that file. So I also had 16 readers wake up
once a second, each reading 64 files (split) or all 1024 (full).
I timed how long it took all readers to finish each round and took
the median over ten rounds, then the median of three runs.

   1024 cgroups, ms per round with 16 readers
                           base     your diff   patches 1-4
   split bound            91.61         56.14          4.32
   split unbound          94.03         57.23          4.44
   full  bound          1496.25        800.35         64.43
   full  unbound        1520.26        808.42         64.61

That's why I'd like to try combining the two. Your check saves a
lock acquisition when there's no work on a CPU. When two readers do
have work on different CPUs, per-CPU locks let them flush in parallel.

 > Pls keep cgrp->bstat.

OK.

I think we can keep cgrp->bstat and still split the lock. We already
have the per-CPU deltas. For each nonzero delta on CPU i we could
update both totals under the rstat lock for i.

     add_delta(C, i, delta)
         C[i].subtree_bstat += delta
         spin_lock(&C->bstat_lock)
         C->bstat += delta
         spin_unlock(&C->bstat_lock)

For C, we'd add the local time charged since C[i].last_bstat.
For its parent (unless it's the root), we'd add the change in
C[i].subtree_bstat since C[i].last_subtree_bstat. This way a flush
of C alone still updates its parent. We only hold one cgroup lock
at a time and can drop the cgroup-wide last_bstat.

After the flush, cpu.stat could take the cgroup lock just to sample
bstat and call cputime_adjust(). We could drop cpu_stat_mutex and
stop summing the per-CPU totals on each read. Your check could then
skip a CPU with no pending work even if tasks ran there in the past,
since that time is already in bstat.

The downside is an extra lock per nonzero delta. Siblings running
on different CPUs can still contend on their parent's bstat_lock.
