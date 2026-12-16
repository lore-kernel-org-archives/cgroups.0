Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429422;
	b=UN2+i49vYZNEpp5u5NmMOQT0gYsFmb8mP7L0kKwnKUYRyLJs8CcRJZYtjLeELHfjlWs3
	 YzqQmEb5SLFUofO1GwJbtJ4RTchVafuYebC6SMMNI01pX5eKJRdA66JSBI+8I0qLYPLrh
	 QVkMKqojrG17ucgk8IcvIMu+VmSkHlB5knXWOP0drDxRy4o2VxYfi5zX09W09Pg42xQwN
	 VqC14tFlwscihPTbXCb1xjmXiIhAp3Co/VwD8HBKUXG3Er037NG0KkfX29+Cme5i77mcV
	 ek88g6E4vL6zq3gPAYj/VOxDP+gjI9Xr+0At0jYsBsGa1jNfjtE9z//eqUQ19oP+foA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429422;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=nWjLyNQ5MxVraAPBH56n4VDQUwj4BT/UQ8H51cRXylW99e4nwoPF2p55oErZwP21T/y9
	 r5fdpxSNBGe7SAmNpnkInwTRVflrJSFSWsk9OuoXoA6oVALtNgKPdtvUXdej+Y60B2JrH
	 BLrLOb7RB95lzVszAOmepW+C4DtNy2DB1tZJ2uHcIs6eZ6rvhqlg4BhvClJj+ZtCWoLQN
	 tj3/wW+LiaAYyK9FD1LFBBv42+olxEAPKV2mUt1rj9idsKVvHKVSn2K0OUSzc3CGpKL/h
	 kIZ+1FpsTdUiUZbvxOt9lTZhmfnmmfbjkvetwfkwI9zzCMLXsqBAlScXirjyHDdHrrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EPa2pIwQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=amCl0UDS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521CF606A332
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 13:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521CF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EPa2pIwQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=amCl0UDS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797429419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
	b=EPa2pIwQqKbLVejSiT0AB8+KyILIne3yE+T6oDGfpg6owW4I/uQGA7nBFXZmHxX+9jSjwI
	H3N5cTEMdzKZFdEl9OGhZqFuHWQRGwYpLepmh3MOw7ONHkPyfGfPtfQ0+Bf2EVHY7TcUAv
	UBTaT3TmAsOL0UfChpcYFAkewYB8Pi8=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-333-E7AAdJN6OFyxHMZxFSNKmQ-1; Wed, 16 Dec 2026 13:56:58 +0000
X-MC-Unique: E7AAdJN6OFyxHMZxFSNKmQ-1
X-Mimecast-MFC-AGG-ID: E7AAdJN6OFyxHMZxFSNKmQ_1797429417
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a82fb7e71eso1109034f8f.0
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 05:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797429417; x=1798034217; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
        b=amCl0UDSQ4dVJisaFX2YG1EmTEeQyW0YDJcExKGuyybclucGJa6Yd49EejJWr/6O1c
         bRGh6oy0Dvg6kXtl2w+Ts+jYDdk3H1gIwg5Ffz4sIOyP988KJVsJWVJyVRG8cFM7BQ1X
         bYPpmcyrmf7NVzx5b60VdBNNSZOafq4Jdyh5y5Lq6kxXmzoheNBCkOBC1l8k/LRQEukM
         gKHFMIRQ3qBheCi0o5xH13GqUsQwCMK9Kj8yM7pLRReFRjsdsoIUY4u7NrXZyDgZMHqp
         sti/B2c+r+81wqSJZf3GixvPwr0AeRbASdWgkLEqljuRydrg2N5pFgR0MoNRP3KvEtwd
         m5Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429417; x=1798034217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmNjBmicw2Z0BI8qr1sD5uFMuI0kXKMSmUisHjSRKMs=;
        b=SnSD6mY2ZMqw9FVldSMNCdxAtQRfk+eMorxjrkykWmVo85hbd3qw+0XsF/jZ8mlnzv
         PJujamreTcHWsxactGwt+/sgTq2ydkzj53G00QIgEnf5/OoVgP0R0qcqIZav7Yi1RzcM
         7x1w4lxU/EhcZT8OR/ZljsaMH6r3/efoFf79942kRfFJyqv1bI04TFadZ3l9yDpoGfbj
         tuA3XscDbbMOW6xF39d6VXE8cc+gLl8BIqjAZlGMTxPLEGTRaKjpLcBlFInjx5T9vHfp
         2Jy8ZwUhEmw3cHItTiTvCY6mTfm6F8dKrFQ2TrhBlVCsnpSq3RhZ2e2WtX1UTpFWoQ/o
         DlMg==
X-Forwarded-Encrypted: i=1; AL+hErH0/pVh8vqrKKjsN2zB9CuRpqi3HmEHo3ADew21r+R6whtG+BCTO3jLyvtq+W7GpPXylKdf58tL@vger.kernel.org
X-Gm-Message-State: AB4q+uFOwoz/dQnbsVtyzDUmJPxl3yA7FoG1AsqYTljb5UfCre5uImQN
	Zw3YMNmu75Xv1WLVptU46ofjaquSvAsgvyEaIXeckfnKxx+Uf7DeHTHfSHLM5fP54K1ThLtVyAx
	t4dFs5/nZQQMDKXITKw0B4LPSjN3e3jAaKD7AlI62sk0N83T0fVPTVQmRncw=
X-Gm-Gg: AZFdTZeo2Ekv5JGEGxQ/tVr4DIKfA2vRyblU6N4QuQscYsoWD7Wa7I1e+lcPNbNOnm3
	oIDCvxdrF6/Y8KX0OVBhirmL++SA9Ka/pqUP/RAgJhw07pY4D850KnDO8DCbybdipdKVua3yg5V
	XBXGKp9h1Qk1Io1HSEFXZsnsxpE+GKYzKUTfwr1/dTbHeBjmG+A1yVu8YtNc2ZJ5jeB52Opl9S7
	IqoCKNPIEI8kfPp84297t/oayps0s6Q7o13QqXYOQpHHlR1aaK6WjiUWImkdxyPvr/4feMkTFi4
	cfndzNWxZ/RcMgJvgPJ40xnClGNpoMcu4c1uIGVMFpD6KQYLTrXrAsbyjbIxLOUlHlJFZQ5dY/L
	5nyuxT52lbHSHFy8fW+uhbtwHG5AYpDhkk6+gBypgGs0FkUJfyXM+pA2fBvRGOrsB4teF1i4+lY
	gUPbikQVqq9RnmnQ==
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254871f8f.3.1797429416909;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
X-Received: by 2002:a5d:5f90:0:b0:4c9:845e:7722 with SMTP id ffacd0b85a97d-4ea596e8d83mr5254840f8f.3.1797429416558;
        Wed, 16 Dec 2026 05:56:56 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm5628899f8f.48.2026.12.16.05.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:56:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:56:53 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <ayKYpSuAYeAFbvHf@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
 <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>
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
In-Reply-To: <98dc3d7f-9dd3-4c31-8ce3-a83a971f833e@efficios.com>

On 16/12/26 08:48, Mathieu Desnoyers wrote:
> Hi Juri,
> 
> > Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
> 
> Thanks! Besides your comment above dl_set_donor(), the message of this
> patch will change in two places in v17. Could you tell me if your tag
> still holds?

Tag holds.

Thanks!
Juri
