Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368103;
	b=vLfHKcFpYQMGG+VdGvjxKFuGX5iIZLafl5xi8nuAc7VwNd34s2s5lwJnEv2klbnnxvHk
	 4uspNYTdSMlpgG22kaQc73PIIYrRjaA6cLQzwfCEzTpX0YIzZoa6lY2CEWvDlgtypSM+M
	 nahzkMEhZBNVH0LGLdFB74EDtGl4h0WvpszO0XnxuRVmSgDRI+LWNhLxhM/nyqsWw1n4L
	 JGTqu3pYc7y167HYyRPKi8OENqwV4sPIK6IaqDEM9mfQ03aSF/ayaNdi3HzMtBo3jJZUS
	 0Y1tcZ0zaGAiPjOu3J4V7kUPbAALgsbYFaiae81dBjz6MuiunYwxJzt5zFl5SLFXrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368103;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q6vpDo+I/CBbz/gkrtbxgH7JYglVjiPscnleyiA+bNw=;
	b=McOlkYSWoH7+GPJXmCdGcHNLUeMV2yELzLQRO/5FXBPDpytQNrLlfIHsAxi8zkt6/6rY
	 eGAplu11hNLuSsJRoVkWzK6DQMwGqPuixkjJ0URlD1fYeOTDdUNq9bsyagSfeuwiPBLX8
	 4ldMwwY7UManxlzBAcj1rDvaMNCzsKOdH1wrqWI6eWkF9Wwh6IBWprp8bXq3hjXH9DgtE
	 h5a3D/3hHAwzKF6Cfp5Bl76JEmCtr4VH4XUSaWJboq1F6J7yQPUP7FQy6rrrgYZV+fVpR
	 Va8XjGVuNmdSwGUxDembofnYKZbRydbX1ko+ixwjWid1m3gtQFjIpgVqaP5m/BoI5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drrl02gD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A197606A331;
	Tue, 15 Dec 2026 20:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drrl02gD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 702EE1F00936;
	Tue, 15 Dec 2026 20:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368102;
	bh=Q6vpDo+I/CBbz/gkrtbxgH7JYglVjiPscnleyiA+bNw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=drrl02gDZVrixpqkNgIXXPB3YNA9dEMySvWC9PdM+/ENrdC7eLvCqp1f6mTniGTgH
	 Mvw/sAy7pIrR12RNULhw08nxvZ0IGU3L8Fa5Qjjvmw/mI/ysPknyZ5F1ubdv9uN7Hy
	 xTVJrgJFO0b1HuPiDXIjB9OvjkjbCL1KDZOCIeWCop2g0ZNB43MAeIOdh78QoGNGp7
	 3GgQlSQPoDCUYw1y2r5Xy9V6o2Ew1Ky58CtbDhhZDnmeQsJMKvItGkPwBbe+Qq9tdI
	 hhfK7zDkObA6RkAo0eUFuM0X+5963zK943uXVkrYOwAFBO4GDGXO5KJE6smeCDqdX/
	 CwtHx9aeAnegg==
Date: Tue, 15 Dec 2026 10:55:01 -1000
Message-ID: <560b68c4f0a15a93bbaf7f2db4e91429@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>, Jonathan Corbet <corbet@lwn.net>, Waiman Long <longman@redhat.com>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Zefan Li <lizefan@huawei.com>, cgroups@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH cgroup/for-7.4-fixes] cgroup/cpuset: Handle the mm of a thread group whose leader has exited
In-Reply-To: <20261212130049.185644-1-ridong.chen@linux.dev>
References: <20261212130049.185644-1-ridong.chen@linux.dev>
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

Hello, Ridong.

On Sat, Dec 12, 2026 at 09:00:49PM +0800, Ridong Chen wrote:
> Add task_is_mm_owner() to choose the thread that handles the mm, which
> is the leader if it is alive, or the first live thread with an mm in the
> thread group otherwise.

The following patchset makes cgroup track which cgroups a process belongs
to on its own, so that a process whose leader has exited is found where
its threads are:

  https://lore.kernel.org/r/20261215205342.1042564-1-tj@kernel.org

It adds css_proc_iter, which walks the processes of a css and visits each
once whether its leader is alive or not. Can you take a look and see
whether handling the mm through it would work for you?

Thanks.

--
tejun
