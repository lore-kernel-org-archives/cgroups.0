Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728748;
	b=rdCWdrLXalBQ7G7f1SCCveAJ+dONPb6nbpGe04fIvYi/tZYpCAM1o9zgH5GQQ4AsEViT
	 Rrk4czofk7cQcDTB5uFnZM7KjV1XUczq4FnZRLKSzVIIGYn2KCbDgohAuZQQWbckWUaql
	 Ba43oYNjUspPefCrTl6gFxhWwfLeZope93quMFqMNZv2hjzNKCkQVECo687TIpuaCFiyK
	 wAEkjhv63HoWR0vNpz9jGosHAq/XnaCCjmvF6cLBccEpeyN6jP4DGLS/zmuyTqdm9ejYv
	 SNMuQY09bknXpWTdjxLSSJEUfUFiEHuQsl6SfXeoy9gMVLn7uMfIr2FlpWtuT54OSwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728748;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=B17e+zEJBlZzoF3kAM+itXKLBr7Y/ZZSVwGWhD/8IL4=;
	b=Shdg3rJrT9wBrvdqutOUPnlJgBWLl3tf58pyQmfYPnObJe71sb8Xfn2u9CUQzgQI3b++
	 QqYsd0BRcTkeJuNfs4gfd29ZOfhntbbp9G5dAIru/kPYi8582ah/rZF2CfASgfGk+puQK
	 qFOdccl6umuJ4HQ3FlkmYs4ORoscjMMwDWgOTttkGu7d561TNXmJAuuPx1vGmzsidsW7N
	 xpLbKMUpVJYvzlyJSBR0PBiY5ToBO2CR6kFLzP57cu2Si7MicYBRI1yTQvcqaWNoHEMb9
	 oWWNp3y0rfiXMY0hiVhZvhCaE7d6UUNrgzaWXb5HNLo9PQJx2J0zX0sh1+DZrKDPRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=wb4slkruhzajraxt7ghztvx4ni.protonmail2 header.b=hnc9hihS;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F36606A31F;
	Thu, 31 Dec 2026 14:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=wb4slkruhzajraxt7ghztvx4ni.protonmail2 header.b=hnc9hihS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=wb4slkruhzajraxt7ghztvx4ni.protonmail2; t=1798728745;
	x=1798987945; bh=B17e+zEJBlZzoF3kAM+itXKLBr7Y/ZZSVwGWhD/8IL4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=hnc9hihSb+kfq24WQ1VuFVkdF14GVWzAs/IttPo2WLona4YOWq9yubPC7CWYnnR2p
	 C2FjLNDffrUBBcSNLTQe++qG9jd8QyHD8pzIfSFjsECtpNra1FtD4+MV54HlqoKhn4
	 9qeQ2AG1X4f6TZ+5LeqjR65KL337SU2+B1nHY6y6dzAP35s1ARothvS07+x8O5k3+H
	 y1e7KICehCYFqzAfTLfqxtkadf/zuyVFo266+SchV0bpLVP20kgQBFakzyseVQHbPG
	 9yMPvFsGHWpeM6LEckw1wrNZYkv+vxFe6OKVNurK9OX8KFGgiHmpzMmUfLsNC61kwW
	 sgsSRXuzAiJJg==
Date: Thu, 31 Dec 2026 14:52:18 +0000
To: Ivan Bush <zzallirog@gmail.com>
From: 24bit192khz <24bit192khz@proton.me>
Cc: Yu Kuai <yukuai@fygo.io>, Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, Zheng Qixing <zhengqixing@huawei.com>, linux-block@vger.kernel.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] block, bfq: fix null pointer dereference in bfq_end_wr_async()
Message-ID: <f31293bc-1909-4b8f-b29b-c10e6a2c247a@proton.me>
In-Reply-To: <20261223-bfq-end-wr-null-v2-1-4f490fb279d6@gmail.com>
References: <20261223-bfq-end-wr-null-v2-1-4f490fb279d6@gmail.com>
Feedback-ID: 209992423:user:proton
X-Pm-Message-ID: 4094f222a04d38add7832be68052f07fc6d192b3
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 10:26:40 +0200, Ivan Bush wrote:
> Writing 0 to the low_latency attribute of bfq oopses if the queue was
> switched to bfq while a removed cgroup had bios in flight, and these
> bios are still not done:

This happened to me on a real server, without trying to trigger it, so
it is not only a theoretical case. The server runs Proxmox VE with
kernel 7.0.14-36-pve, which carries a backport of 5e9220389920, and many
containers. I switched a busy disk from mq-deadline to bfq and wrote 0
to low_latency right after that:

  CR2: 0000000000000160
  Call Trace:
   <TASK>
   bfq_end_wr_async+0x41/0x80 [bfq]
   bfq_low_latency_store+0x1a9/0x1c0 [bfq]
   elv_attr_store+0x85/0xa0
   sysfs_kf_write+0x72/0x90
   kernfs_fop_write_iter+0x153/0x200
   vfs_write+0x274/0x490
   ksys_write+0x6f/0xf0

It was not the disk with the root file system, but the whole machine
still hung and had to be reset.

I then reproduced it in a QEMU guest (2 CPUs, null_blk) in a slightly
different way: a task in the child cgroup submits O_DIRECT AIO reads
that the io.max of the parent holds back, and moves to the root cgroup.
The child cgroup is removed, the disk is switched to bfq and 0 is
written to low_latency.

 - 7.0.14-37-pve: oopses, same trace as on the server
 - 7.4 without the patch: oopses in 2 boots out of 2
 - 7.4 with the patch: 3 boots with 3 rounds each pass, no warnings with
   PROVE_LOCKING and DEBUG_ATOMIC_SLEEP, all held back reads complete
 - control, the cgroup is not removed: 3 rounds pass on 7.0.14-37-pve
   and on 7.4 without the patch

So the patch fixes it for me. I can send the reproducer (one small C
file that runs as init of the guest) if it is useful, for example for
blktests.

I write under a nickname, so I leave out a Tested-by tag. An AI
assistant helped with the test and with this mail.

Thanks for the fix,
24bit

