Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053225;
	b=mhYLOoh2i+Vr+vqppS7P+WKeyQkNrQdGMux/8gV1g31o9zCQszWC5Z0sJkZh8p+4fAEB
	 6oORuIu/Sy7iJrAvk3FRcZkwOFpJLgC1vkZ33mggwucHkNNMVb17V6A0Xa+6AO7sp6WnN
	 XSQQQYpkkzoCG0HZAJNfOnFBP5ZPvxqFdZoAQce272mc+BcAsWlFuZOQFFkQTQPaRcrvM
	 rxJTE8dw6ahdQn5QYkGGDNZU2vbMZppGvt7izbk+j5wG43/LDVdhIBmrixKMUun5JCQzH
	 74l98yEaDBQxARk5fixh1hzc3m29wNBPx6PRxffTSCehmDa7c+yGvrCC8JWGB5PJUCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
	b=kB4W8MdkRmslFgRV/x0oAZStNIJyLWH9pCyHqp+8RcR/9qzLwgWM/3krrxIgkvvgWAHV
	 Fsmv2qqPl+zKBdarx4Vodz1rkUYI4HXsc7/h80/1B7eHEU9YsJMS+OKCMRp/1gHknrl1B
	 nVZKFbocwPxHi0gt0pOgXXjFSXS/8KxsKZPV8JLLZceo2Vp08aNw3zH5wagi0NJpSUUpG
	 EQMPdevC48u8TTgrxauk9LEW7ur5jZc41cMzOfLAtTMIxfSUhaLtchcO724O8Pry2rT2K
	 1DtaFJbohiTFMYIc8EJSCQVwPVSB5Dy++qoCeLEV8QNhIjwyAFzi2bfCr5TWZLXTUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a44uvX0B;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0EB606A320
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 15:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0EB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=a44uvX0B
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67990a45e02so10857253d50.3
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 07:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796053223; x=1796658023; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=a44uvX0B+op0mClUgmHQ+MIbWjy/LvT0VFLYU/kzYHDomjhM/mbr0gsm1+FDYlutlo
         XiAYS7FW+m4wC9Xoyh1TOgSvZWeMumBn6L/4A9tNInvzv2bATCLPR/sQAA0i4CJobqH7
         manCeuz11SRCLVolfPvdjRlhoD/cc/0AdvPk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053223; x=1796658023;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=O/n2e2cW4NMSeHbsxOe616aTGxTAoKGARMOFggHm27496xpFiR/Ipfak9ZObb0OgzC
         eXPYa65TW5e82AMZm1O0irGibKusbGXvReqP0KKs4PFFSIcIkfMMujTM0nrP3gybxYT/
         7vxZ0H8qwWcIJPHLMioUh52/eCHX/GM2FIsO/3B4Il301cU/86ChetDu1dvyuxnPgrPy
         2DabD9+7v8WchURRzD53MD+NwqAJjwHJj/E7nFyPQ8eNPr3xePbDc/IyuQ7NeexQYBc2
         ilCjLGDj4lbER45IsLJ3hG4l++dQpfyb3P+DuQZUfL1ZsKWGkdBTJE3uh72QoThjTVTr
         Ht2A==
X-Forwarded-Encrypted: i=1; AL+hErGOEyOQ2Kgn3wRxylRBUiZZblWqOyyawW1uBuapAvoisbMhdtPS63Zqc0BA1yDUoe/XRevl/Lvp@vger.kernel.org
X-Gm-Message-State: APuU4Z/18NJHmgTsHG2EUki4jy/4s09wY02p7/5D+N0ZTyygvBEhA8kX
	eYm8jsWC0lLHnwXVtkPa1RzkZ9fgojTxIfIH4ClSq2K6L0Q7TY+TmahGhj0eq7vYzT8=
X-Gm-Gg: AZFdTZf2enlDqOVuf7hAwam1fe87EJ5baOQAf0NFv3kLziSSfF1GZYTG42xafvCkQ31
	R7ZFtzPAjeNY3CusTrMIAtf+c8W8drC4ZcbN481ZVVQ5S891gqL8qK4A890UYjp2trcTANaVAoR
	RDN7/PO6e7VHtufwJ5kmGo80BuwartmgFFbjVGX62pR2e8QcxdzeBKNXvQ7pdEaGDvv35FBSUpM
	V2dHdpvmH93KPjyI3wsmC/RKKVRKR9YtBUwCZ0g3GZL+bOAZeurkw2sn2BQ8OVmIV1PiWWNnGUI
	RMS2CFf/74E53a7x347JPqOId154A4Ruignhdakr+pFYDrmEF8G+9t8mzyzyCIoZCUZ4zs8URdh
	8t+JIzG/V1Bo1MqKXDgAoZXLALeKYgwQ0KRwVRHTceGBhAaRDvtMF/JRJamKQhUt2GjssAlSiLd
	COYkH0wwfyyZUdbWbrZXrToST2Iup8JF1KmIcqoaIijnBvFASmZ/npp1PwcRtHW5Sf/n3ZzFmWo
	W8sx7Yth7xnZA42uOZwMmjaVsQf9S4ON1I01asO36BDzjb5azpOF3/OoIaJAOvQAdTXeGIkCHHF
	hpojXcGMsrhyXhVJMnZjVre5F9Lx3l1LUcagmC4LZpnHZXRTN7euSNbch/JMeAsCOnASyiliBvG
	XTeRSanMjZXRRSWFz6FADOdSxdvAtDqns29EQsOP2r1uhXEjLzY3Ppdj9jw9mv4CxPXMAIuL0Sa
	3IB9BvoQRAeb2ZHZyoNwPswz6wLdeygTcDm+kK2zAi6TU8RHBfXxyMa5h0SMiWgLQqRUMGaA079
	M7aYK2iov9c4kPD3QDIoWY=
X-Received: by 2002:a05:690e:4893:10b0:67d:d80e:bdd with SMTP id 956f58d0204a3-67df4439a23mr10664172d50.51.1796053223288;
        Mon, 30 Nov 2026 07:40:23 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm15404611d50.20.2026.11.30.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:40:22 -0800 (PST)
Date: Mon, 30 Nov 2026 07:40:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Serge Hallyn <serge.hallyn@ubuntu.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, driver-core@lists.linux.dev,
	cgroups@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] sched/debug: Drop the "..." suffix from truncated
	group paths
In-Reply-To: <20261130075842.GI2668804@noisy.programming.kicks-ass.net>
References: <cover.1796009856.git.chris@chrisdown.name>
	<e862fbf44f8775897fde00c76fcf111f4ab87857.1796009856.git.chris@chrisdown.name>
	<20261130075842.GI2668804@noisy.programming.kicks-ass.net>
Message-ID: <aw2Y5DfD5_AkM7Sl@chrisdown.name>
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
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Peter,

Peter Zijlstra writes:
>So truncated paths now look like: "...oo/bar", rather than "/foo/b..." ?

That's correct :-) Since the leaf is usually the part one cares about when
differentiating long paths, this seemed the more useful end to keep
(thanks, Tejun).

>Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Thanks for the review!

Chris
