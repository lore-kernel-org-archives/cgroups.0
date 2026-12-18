Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597786;
	b=iAcizatylgDZTmYK87ky+jAgsarq8Her094RA6bVwNwBSmqbRkh+fARYRsk35kCsNQQ9
	 /2WWMDfpBKiUD3G09t1uhNvR3lpN7R4Gya+pReEIyBF1xZODJbMtOAzL9eDW4fsbdx8uB
	 pfLmKzynz1eYGFFGVk+HEUiUOtIRdQVswU4gHjjMp+TXkBvOnBxE8d41GPHCHauvucrhV
	 LEY8Ux6M4o1lqyl2NHWgQlvajq6Iin9P46XWZ+QtPP4NvgmraTxYBFh6nThB+G6xC3mur
	 kC4Zioenznh98kKlIBnKt02a9pcf4QmqwGoSOlguv/zQytV6J77wUyXTyh/MlMc6WQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597786;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=vnfPs3Sl+M/FZU2ktSu5yZwwakXENdkmI6V2sYeqTaKbv1dWk0SP66zxfIwJDrUDTGEo
	 8s5Sy8WB29tQ44sSgIUO8tiEPXxQtR5/g3diWQXYniso/WulY+SFJyLugKG91JEB2c0Kj
	 ylmtb6S+PfxFnBEyIPS3K2ghhpP9hGS0eiD7ExK88UxGUQ5h11BSk3Xt2Wwj95ecX87XG
	 ZR5uLtcNNFTPgYIIKk/7+A/2NO3vHJ2Jn8aIEe94H4D8vTM9oyRUFN/3AGftOEq/pUotO
	 GVl+uXfglE8/BzW8X0+YM1eM9fULDvlHo61NlqhgKQHnmmSRwuRhDIvFx4va+j1BSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VIiLbR5W;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="e7hzBh//";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356FD606A6AC
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 12:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356FD606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VIiLbR5W;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e7hzBh//
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597785;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=VIiLbR5WtHGNbxxHxQ5pkK+9jZn6LritO0q4tYf4PjvvRIy166siH6nWEh84zYFFHL+sWw
	zWaqojziV+0KkTDP0VK7HHLcy6nm+2d+c6dxGoZtzzYcTny3x12Rf4/ggo3I8PIUQQhNdn
	DWudcwVvXyUO6LwUSMuFA28IlgGFgU8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-484-9L3l8Cs5NDSYbnI6PvWFxw-1; Fri, 18 Dec 2026 12:43:03 +0000
X-MC-Unique: 9L3l8Cs5NDSYbnI6PvWFxw-1
X-Mimecast-MFC-AGG-ID: 9L3l8Cs5NDSYbnI6PvWFxw_1797597782
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a68703d177so1134847f8f.2
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 04:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597782; x=1798202582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=e7hzBh//YFzfFeYUMYSVZlFeiDUBPXIq7hcEKIWn9NJdXrk00b6GinZXG/LMbtnxGo
         6vwJvudoBDN3BVUxk38rRvRuLj+ToqTdP9+YwvBzN441ls8yF71lWM62YEkqEcqDOqIx
         5iaOnD1heOQvHlLDlNhkJ7ltG41Hr1c4WkB83Zgd5QWb2IuLia7xyROYcX8ITQFH0QsG
         fJPHV2iOvZnDd5zjzMG0hJnRkGGO52fbl5tM9lPfAtdYsrlC1YHG0ZulWpps2oot3QQ0
         DqZVSoHFVhL76e5dxk6XLXR8tr6vTjqDOkyBLYGb5pCBY2Ka52380M3AbLeSuB4UlMp1
         HqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597782; x=1798202582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=GDiowneDd2T46X/JoAaySHNaEydFCD6y8j8xsvhv461t9G8ETIhHZKabcVIpp6m38A
         8BeBKC2g8wG4rSyXwZYGX8MWtdzcg1Q+aHZrzRPB7ISlLZdF1WzEUXA6Z+37r+TEvKO4
         tFVpuDw+IH5KbGw3OdCfyB/Je1yqeXOsJ6NYSv8mADD0UF5tjae+kwoiaSIXfNKdfTUK
         eQC4GlOQMr9ZWP6eetgPuZpWLSeXQeFcig41o0RbGBEPEXlqEZwlN8BDbESgW7l/vh34
         nQJMxvO4ChqlidmDbcAEkkD2cbGU5WVz6Wkd1nkTFaCzatVYX2u3D81WVcUr9PHYYLpI
         YjIg==
X-Forwarded-Encrypted: i=1; AL+hErGPYwIvsGx32pKT+0FGv771Bmht0UBMze/A0SkCT4OATC/IiiSJJTUpBYU6Q6EZUli1PEb8MgLE@vger.kernel.org
X-Gm-Message-State: AB4q+uGeTpcZ0zXq1D1WxCrCkoVLhzdmfVDuwu1wyr1QFIUyGGBJw93T
	E65rXCFC4jmzvhZI4HtlImj29Wm7GcRml5RJDO/wtRD380JalCYItym/R/qNvrwso4E3TCAiXTY
	k7OUW51GKM2RSvwRgBGjQ//6Yz1BwQunqUnFeb0MED9EQxin6va5F8GTEfmQ=
X-Gm-Gg: AZFdTZcZxYMPGeJ5ApjriZQQdWbz2rtyOtz2+VfPaQV+4xVbSGVWyj/cQtqwp96/VV3
	/hkYxbuIKih0ol2jBoRPkqOaYswJBQN1lHU6N8b1EoBNEMfoaQw+foVtOgNTTTFzLwpWFTz1SeA
	GVTHarANQOk1dmgFcHuEKhWqbUpI3JGBpMGhFarzSKnUCpP9HxYgbYlzfrjiTRjrRkrowefc8BZ
	M0KZRBglSW1+qJQtfbnaj2e0ReA5C7uGIiSjX6k/nVh5eWJN0aJFFAwJKh+NQfuxLjGyiaZKChz
	Lc6OvPQIqltTj3Z297/7fxL5y+IClqATnhAuEepyVUTyAaksytHFMf7yZGxmBDDfmyJEkn6sHUV
	7en2WE0IT/fGfLiNLvvI+hMU1Pu5cx90GFLLrKZtMBYVpKAGBLDZmov64aBUfMmcl2Clh5ImZ5B
	2ik9iiVVvEZEOnVw==
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929219f8f.55.1797597781715;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929129f8f.55.1797597781018;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7488335f8f.46.2026.12.18.04.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:43:00 -0800 (PST)
Date: Fri, 18 Dec 2026 13:42:57 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 4/6] Documentation/sched: Update SCHED_DL admission
 control
Message-ID: <ayUqUTPEKuzznEXq@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> + fair-class tasks (see :ref:`fair_server_settings`).

Nit: the label is only added in 5/6, so htmldocs warns at this commit.
Swapping 4/6 and 5/6 would fix it.

Thanks,
Juri
