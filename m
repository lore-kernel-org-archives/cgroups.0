Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569778;
	b=TyYJAH1WuXv4XxtKpArt/AuRTXcK8yQAg10lNJME1x8JEPYp0GX6WhpKc8nKnac0Y7Hu
	 IVj6enN+fnxClV6NN9OmjG4rMkbg2+jZPftZ0e4NQZdlC92yO5lnoFSMWvU1eypiSWJIx
	 keFYeC/kQswJcZiqpizlsMfMPVZn8hhV5OHVwXvJoLzbt2FYwAQkIxXU4qZPvZnTlBAUR
	 JUTCrHV3tHnTuzOP4qGhYOeFWJXwVlP5kdT7t8K+bhdM1f76th6lpeSHYj8k2Xf1VnWWn
	 1uKI7fCQI+jBtfF2kAH7b97FCjRcvTzkkw9R3CoRryt9ivYoqIjm3UslGQFPKO/iWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569778;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=TP18BsGaCj1oTOCqU5AKGVm4NDItDqfL+HgYUq1+fg8=;
	b=RCGbJZs4DhaHecMtifBPFpVcbvFMGI/a4aU1r06SomuxsL2ME5Aeligl04gwREYHFkaL
	 5mvf8yfYMyynI7NVQHwbI0orUPQi+gca4+qLTXlLwrXNneM4p/oZynyMYoHa2++BACDBn
	 enbV12DRLWJnNQX5NmFLHLV2NvHgqOVvxXsxNbC+Q+gZuwPJ6MBI+EToeeHi1/eMCF+fG
	 AVqgNjRkmbDXm2fr2fAaFzgPjNauQZHFlvhfzhjTu1KNEv+6TPjMySgPcIa9K3YBP3Y6V
	 AGFcFXy9ZeFuEElBE/LziPjL1cPxupBMDcfe+XWuH+uVtv5bMbxd96iE5kHx3gvl+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUoAal7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F36606A321;
	Sun,  6 Dec 2026 15:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUoAal7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EAA1F00A07;
	Sun,  6 Dec 2026 15:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569778;
	bh=TP18BsGaCj1oTOCqU5AKGVm4NDItDqfL+HgYUq1+fg8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fUoAal7UQMvi5jY1CzqvjNqXwQpp4iPL367RXpH4GnJRrEg/VEzawmGO2dFR+YUKL
	 +yXKx2dOh5z0STweNPYReS6Xc9pBCrbHOq0w7khbOrjQ8/GQci8XnlK9fefvSVZjC8
	 e+7Ud1h1tE1VY7VWo6wE2F+hU1Y46QmpAhxjpXmK4cOz2eNCkyBX2MAtcuDy2JUUlg
	 NWqLn5EVRHJhP+FrbJNs8Niyhen/Z0CwtPcrTKtgWLgP90uSCCb46WO/ta87K1W3SF
	 6exmvuRDcs8A1cW6YrgN8sGy0up1I1rfOnJI+damJTngZswoRJdegMqLHUGMVqOM++
	 wwcJiwNZaYOTA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 56A5B780043;
	Sun,  6 Dec 2026 10:09:37 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 10:09:37 -0500
X-ME-Sender: <xms:sXoVa9Gj74UW4Buv8jQw4r9HvjMdUUe7kA2ICuKvYeHLxERQEyfxtw>
    <xme:sXoVa9JZcXKvDrv6FiWocDPbO_D3vcnO0Y8__PXCqxOQf-XxcNTWim8w2wZFQmK3H
    WT49f04tLLFdsB1LnOMtBVH4H8dmyyKpsb3F7I_ZGtEQ85Zv0dbjAJl>
X-ME-Proxy-Cause: dmFkZTFcfJ7oupgA6iPVY0qVZ0JlBhHzCTtkNG1RA/Grr+bR6TMdkiLXhx0pJIkepuMBaL
    QJYp5o2cp+uB05wjgUFgyFxUFquluGoS2jDEg8yXYf2W0+QBLCk12fNNuiOCVSj1AWxEcg
    8IMKzbeJbvkYtjXGBKdpp/H1iGba6WvMR7zlM0NNEeMYmcVNr1/zy1YtP/PTFBJ2kB+ZQr
    TeJZHCndrJ0+Gry/BQD7U8WqwG3ilFDzZMH+aGNlf4bDtkEx7ya7PoTIPAJmA8lfxjkGKZ
    HRae3QKLNU5yU2syUHsj/dtvZ5SKUqmpc90TyGP7pOsYDqZCv9qQ9xmFPuGcmIDDu/imo5
    VxGr/HgIinEBP8B67lirkTTQ7eNUnPl9w1Z4R/QuH5fNYl8UdHJxOA/o1LGHL4kkBGQaY4
    MZWIN4V7ztaAc7lDj6CQQyi+AHa19BMcifpCtoc/o+BpQ68bcvJ0bn6IBiGtg+YBQCVpcw
    r6/G0EdWVMHYqD6y4RtPBeoGOmTR6odlpKNoS/lcznYQbNpkZ477k/hQq/vixGBsComoa6
    aG5oTEuHpzg/JjkZExuvUCXIIrBLm6bbsVGV56zhkPc/Bg+GNUEurS7LW8uuh7j5HOva8n
    Pv3I7GRl948nu3gtNIegZuuTBoYG3/Sdwc3J5JjQ2kXNH+4c4dELTliRJPtg
X-ME-Proxy: <xmx:sXoVa3TertFv6i8XTHXAQSHfHxwfKrBlBm9dLE83QEpBsb0q0GSwVA>
    <xmx:sXoVa_vw0wceXPGmpL_dkMaQye5AB3nP0vu8jEHeSku_ICsdYeUHGw>
    <xmx:sXoVazTI4xyUgaK9R-LWokBwj1qOtpmJB4QSF4eEPZ-tK8jA-Wu7Xg>
    <xmx:sXoVa1j_PdyzoXlIAnuHH9_Jfkala_WCvEuh_EuIShIhaU3-UB8Q_Q>
    <xmx:sXoVaxv4s1wvsCHZxFvSmOwLV44CHdAHNyoXO3OILyr5Y_RzMmF16a9c>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id E7CF5F60088; Sun,  6 Dec 2026 10:09:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AOpDtXLsHCTR
Date: Sun, 06 Dec 2026 10:09:16 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: "Christian Brauner" <brauner@kernel.org>, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Andrew Morton" <akpm@linux-foundation.org>,
 "Peter Zijlstra" <peterz@infradead.org>, mingo@redhat.com,
 "Kees Cook" <kees@kernel.org>, viro@zeniv.linux.org.uk,
 "Jan Kara" <jack@suse.cz>, "Tejun Heo" <tj@kernel.org>,
 "Johannes Weiner" <hannes@cmpxchg.org>, mkoutny@suse.com,
 bsingharora@gmail.com, eddyz87@gmail.com,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, "Ihor Solodrai" <ihor.solodrai@linux.dev>,
 sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <ecd5a590-7824-4408-848f-f5776616243b@app.fastmail.com>
In-Reply-To: <axVzvMlqygT2xz5V@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org> <axQsx5oQQZVvd39o@redhat.com>
 <axVANhbORkGcrITl@redhat.com> <1796557165.1.218.0@kernel.org>
 <axVzvMlqygT2xz5V@redhat.com>
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, at 9:39 AM, Oleg Nesterov wrote:
> On 12/06, Chris Mason wrote:
>>
>> On Sun, Dec 6, 2026, at 6:00 AM, Oleg Nesterov wrote:
>> > OK, this won't work if somebody increments signal->sigcnt, but probably
>> > __put_task_struct() can check tsk == tsk->signal->group_leader before
>> > put_signal_struct(). Still not sure...
>>
>> The last put_signal_struct() frees the leader, so others can hold a sigcnt
>> too.  The end of free_task() becomes:
>>
>> 	if (tsk != sig->group_leader)
>> 		free_task_struct(tsk);
>> 	put_signal_struct(sig);
>
> Not sure...
>
>> The catch is that BPF programs can still reach the leader in the meantime, so
>> its ->cgroups, ->exec_state and ->bpf_storage can't be left stale any more.
>
> Yes, this was my main concern...
>
> Chris, I can't work today (can't even think) but I'll try to make/send another
> just-for-discussion RFC. IMO, we also need to simplify the transition from
> task->group_leader to signal->group_leader.

Thanks for your help Oleg.  None of these are fixing regressions in 7.4,
so I don't see any reason to rush.  This is an area the LLMs are likely to
introduce bugs, and I'd rather take it slowly and get it right.

If you've got ideas you want to see sketched out, you can just reply here
and the bots will do it while I'm driving home this afternoon.  I've got a
v3 that I'll send Monday morning to address sashiko's rcu concerns, but
these all feel like merge window instead of late-rc to me.

-chris
