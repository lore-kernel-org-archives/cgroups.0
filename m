Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368421;
	b=Kg+nDy98Dg7hEkkTpznHUBwe2jWxzNfiC3EJhKwPLLJwi2phCOHTuIC8DI8+kohJib45
	 nAQnA0NBo3LLTCmzV78oejV95jmd3NFB0suGgWl4RLwmVzoY1kZj5Dz60aUE60FNbl+Sl
	 KRSvgwgdTWp+Ggj8n8mLYbSHXeniMoRPraH3a3xZXtCp09tG4aK1/kth1oEl0oSaj8UuV
	 VoPZS0XCXYsql72yJ97wm9Dg7+5geqEUB9Zkfo/wrc2G12ge8h7EeU0Z6wx82NvsXyitW
	 +YLan98cmNrlyg4kxpXTwQ89xZLPAxu4fD0KFcaQY/kPiRuaBayfNamh5GsPsc/+RNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368421;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qBU2fPRCZBNpLdscHhLGiCkG0sAfm712eOi0D+rfOys=;
	b=SsqR/6kjk5nvRHefsug5gQUN1EskY2Z910Ef08ngZWkWqkXyLO0uqCJNVdxVWVju1+MY
	 v0O9Tfm8f0mpQCHqpwBUdob8GOBtEXCuUk73bQNihhjQAOPH8CJ48sxaIKQ1GGg6WEjVY
	 CKHKIkeMLHux8hP/Sz1x69KRb/jtR5s+6nObQfpDLDAPZHFQhkrAl0UFh8rsxf5bgRjZT
	 NnOpZpYddRop561ou0+ivQy/2uuS+gsB5KT7hYaVrC/rgx9SIHlpNWh1n/LxXkpFsR25R
	 hZIy7nCgIUdl5rHevUrxY860b9AGoIxgcdNHGxeVtIIBY3thts4GgIe2BDuT29+n8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDwQ3jur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948BD606A322;
	Tue, 15 Dec 2026 21:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDwQ3jur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4567E1F00936;
	Tue, 15 Dec 2026 21:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368421;
	bh=qBU2fPRCZBNpLdscHhLGiCkG0sAfm712eOi0D+rfOys=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VDwQ3jur6MglFlVtEVeM+EESIoMK9q6fsvJKyH2TeFm6R6lgxTHqUYAhP53SZ6hU2
	 fMyFFdxnDlROZWwnh9cp/guWvaRmBUXaPacxY1c9POFeFLClMe1gH9hWZ4qTstZAbV
	 LrADT1YCpPqhDI9obkO0gIJE4FMVqgzQeUavcPd4I9mX7ni3a/ruJSj6aCzVsLHpRy
	 Dt80S9Z6s8Bo7qNJr7IsNxkUCoL/TiECZBnr7GuZXkM0e5yHZ5e2flKNgi0q7CB4V1
	 Z7iQAyS4s6FNjZLTVBTbbk+q+AE7/SJI82zuJCjvc3r43Ahzzu6qYRReO63Bol3mKW
	 5Ty5Q+aSCJxbQ==
Date: Tue, 15 Dec 2026 11:00:20 -1000
Message-ID: <bcb41c6ed167abb79711c74afb507887@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
In-Reply-To: <20261215141252.22749-1-zhujia.zj@bytedance.com>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com> <20261215141252.22749-1-zhujia.zj@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026 at 10:12:52PM +0800, Jia Zhu wrote:
> process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
> entire isw batch, keeping it held across mid-loop cond_resched() and any
> preemption between unlocking the wb list_locks and up_read().
>
> On busy storage/container colocation and short-lived container hosts, a
> batch of up to 126 inodes with many dirty folios can be rescheduled or
> preempted repeatedly while scanning i_pages. The accumulated runqueue
> delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
> warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
> subsequent switch workers, and cgroup_writeback_umount().
>
> When need_resched() is set with inodes remaining, break out of the loop,
> drop both list_locks and wb_switch_rwsem under preempt_disable(), and
> cond_resched() before reacquiring the locks for the remaining inodes.
>
> 4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):
>
>                                         Before           After
>   sched_switch holding read lock            51               0
>   wb_switch_rwsem hold p99/max   4.7 / 11.4 ms    0.5 / 0.8 ms
>   sync_inodes_sb() wait p99/max   3.5 / 8.7 ms     11 / 181 us
>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Acked-by: Tejun Heo <tj@kernel.org>

Thanks.

--
tejun
