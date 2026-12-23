Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068960;
	b=zyl69APDeqrBnnrXyeclUis9mWkEu5eKFhif87gDTMSOT5bhNbrXLwQ1rfpq6xrycEWe
	 YW8UbdLygx+PYUvyb1lCZLb/KS+ClNVwxyM3aBEH2nZ/z3PZAfcSQ/wEdgYshZAGWgUeV
	 HIGtf0h4m8vGNB7YEmwbHqXwz+rYCC1iJYqwrKdU+jQxYrWDmgn35a6qrASvdmirRjvkO
	 UBv/+1zTJQCxJuGVyiQOBtRxXtMu8ub+FbybKJpw5PrXfRTiWcYWvUaIEbMjZ8+ZTnQoG
	 wsLarGPrCdjJynbC9gFYoX7BiV8f/WTEDr6hJTGmRcdc29cTf5IsfpNL1RgN6KzcteQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068960;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=evvsovK0f+m0FpSi+eI/HM3vVYq17bPDJn0PbdOFsrY=;
	b=cx1GgHd0rCUfF/4CAwuP/5BPydMn6sASkhbzGUEK0+RmQJTX8vMAu1Ryab4gECJ4Hmqm
	 gbm5rCUxmUc0i3xBqAEXYfdCZEj1ldN0/KlmmsPdufY5c/t2yEo1wculx7AAvWJvbx0K9
	 cDW43r2djlqhs7zSTsSmxGomTU7WNKrQ8wteH5ickQOeYR4vAz0uXiIzO+La6IyvK9mdH
	 iKef7j9nbrF/DoZafQLHhjUkCty3Kj0DSUAYMHiAKZ/RntS8GkKz4tj2QlWhNfyXwhJ0e
	 tT+VBTfTwEWOEFE0n4lD/WiNPBkZlsbrNrfW21wfV3ya6pZHxzK6iEe0wCTLJ+Cpq6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3mKc++J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249D5606A31A;
	Wed, 23 Dec 2026 23:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3mKc++J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC241F000D9;
	Wed, 23 Dec 2026 23:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068960;
	bh=evvsovK0f+m0FpSi+eI/HM3vVYq17bPDJn0PbdOFsrY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=I3mKc++J2AVER1g8mnzZpJbDTr6sewMW1JpDINONHs9nVK48BeOtARM/PPocp+24N
	 HTx28DQgn88ogNHQJmBJ2TC0XUXq+eC4BfEg6kUcxztzgpvFCvpcOArRb/fAtwcFw4
	 njZboU/yv9U6D8wI3Lxk1d+1Wc0lo1q/YEpUjbWzwCQhCgTm8B9uTx/2E9l/txYCDN
	 N8P/LTImzwYmaQBtJTFn8ZjETO03fsR3bsinrNPK74ukRBr29WHQw1a+Rk2h1ftkt+
	 pwV+Zvb1xZtWKSRVh+s1dTrbtoQJXQFOLYKC9a/7YftrQTRIjXq6JzCGx+Ndh4qPeW
	 w4/+gYc2PqElg==
Date: Wed, 23 Dec 2026 13:35:58 -1000
Message-ID: <1ee10ffcb2f2942f22b0e1850b1a7338@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: hannes@cmpxchg.org, mkoutny@suse.com, shakeel.butt@linux.dev, jp.kobryn@linux.dev, yosry@kernel.org, ast@kernel.org, cgroups@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v3 3/5] cgroup/rstat: Make the flush list per-CPU
In-Reply-To: <20261223165031.435143-4-zhouchuyi@bytedance.com>
References: <20261223165031.435143-1-zhouchuyi@bytedance.com> <20261223165031.435143-4-zhouchuyi@bytedance.com>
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

Hello, Chuyi.

On Thu, Dec 24, 2026 at 12:50:29AM +0800, Chuyi Zhou wrote:
...
> +	union {
> +		struct cgroup_subsys_state **updated_pprev;	/* back link for O(1) unlink */
> +		struct cgroup_subsys_state *flush_next;
> +	};

Can you make ->flush_next a separate field instead? Sharing the storage with
->updated_pprev is too error-prone.

Thanks.

--
tejun
