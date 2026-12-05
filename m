Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476382;
	b=f6nppHGRf0ZRu8xFaxTQ3T8ZmZ5JPc2xvoHiyQ5SDlpgSisV74nYb51RZyq0XCJkuEMF
	 9qD0akhI93cOVmQd/0lsiXtJE/ErC9LgKMoydbMlJXENoHmK28igdbT0GDtXZ2xfZojSY
	 C25n8effHjgigyteB0If5z797cqI780slOcqwTPk3ews+D+UZUnEA6cNn+kEckciAHGx7
	 X4de8dftuxMY3okKlY85R/rTk7BPzdqCreBUo0aVA2sCAAFh13sMjZwmefcqSI9Hmub/4
	 BSsmY+qakM4qJm04gRNwyd9j9evGTdEeHcAn0cTmIHFZXXMIbsc1lTkXX3ZALraNS2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476382;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PBTJcx05IGeq1HdMkbOeXs9pkseP+q777aVGoWKInfY=;
	b=X/WBN4Rh9SraO6aVtFrg80Gapn/tePjj3JTdm/x0qfmoBow7F1lSzOt2ZGiiC20FK7MX
	 lneF/Mo8irkvJrKGWf+/2E+uC+KU6WjZr9b0KUUddV1ExXVNQw1D651KWWuZCu/FlIe+f
	 gRqpAs7GLaHs0alL4RhORu71lok0yzJ5Wqam38w6NmLab8ijgpwVrFvz94gfFkQlyNg2X
	 RuVmonQwiU75rCsYOAY3xdbGdCFM4gfsOyzOBp5mHDPYuSulibHss3yzrgcz67m9/WUVM
	 Pdqy48ZZp1qFMSRwkgGPQs4ejNChJtp75EMkudm7+QJXtY4rvmVRWI/973yf70ffaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDqTbPri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2AA606A32F;
	Sat,  5 Dec 2026 13:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDqTbPri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C421F00A13;
	Sat,  5 Dec 2026 13:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476382;
	bh=PBTJcx05IGeq1HdMkbOeXs9pkseP+q777aVGoWKInfY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fDqTbPriY1pJoLW6v+YflIUFEF/xP0EFpPRQ2GLOMX3suzj6ENXAnlSr7VMgZBjsH
	 gsvJzHE0jSzSPmuW2zd4om25W2GcRto5qbnNqnxQNT3T28Y5kEccCYAv00wZu16Mnr
	 0H7ARhj7Z1MCKnOyEJu0RPYlq9gw8K0amA8LZAAi3db9fBaTQRW0dxTRH75SNsJKbY
	 fj8gNrkECm+doNZNZQpG8y549pSF9ptcn48SOKQN3RuSB8bVnp/PLL3taZOFo//dEx
	 jyjhrifnLQy6KgoU32H+XUeHcHWG0oLzFFIuYGmRBltw06sSlPGb6sD5rhqD9mBe7U
	 bqhZcEdCImCuQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 1625C780043;
	Sat,  5 Dec 2026 08:13:01 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:13:01 -0500
X-ME-Sender: <xms:3A0Ua5rQJ9ozT9iE1m3VbJuDteJOyt-uAUqNF5sf_MkQnK53eNenFA>
    <xme:3A0Ua2cB5V1gEHcBcQDKIkroPErVuhOAPp-OwWSDKSah4OqvDkywSG_HzTR94Hrid
    zsf4fCB6n6cGtEcJJTf5AfhrnxuY3gwiQ7Mk90NM-J95MFrjxDpeYha>
X-ME-Proxy-Cause: dmFkZTGUUm3XUhpYRRPZLTwGq4gaGfY0eoOdrEPSA13sA0SBnaWsb4ayrS0FPmPFJpFjZq
    F51kjFsJGThXtSf2qtT3D1NBEG6wv0swdo7Gtk2P8w63vxN9roaCmOQf9ztHfLsrZO7VBk
    TVZCIquQKPdqu0cuSP6PXrHzEVALC+r5WIZdFawrnqjGaf3Jks93MW31HtOX69d7lp316H
    3w5dz/gFZOTAqnSXzLohygFlQhk8xx9IkL3qQyBpR5wWsP3yMli4/edLEKpp6YmB6KYmWu
    r2L9HEhbejcauhIk+Wh4yMUDM0mbat8NUQj9An73XB7SS1f7oWqNGV3qRhcXwu3gB+WlFW
    qcZF35fJHQ7FmUf+Kgo5EO/3tJbqSzRA57rj7krkq3wMYQV5uUd55xin6H3I1MNibU7qxk
    gwPq8oqG2vEsyvP9AL/2tocbwkN2OfYa8GvVLMJ53xGs6tVOlrD71OE1cRBxsxZ+gblHWm
    VPZuyNaywI98bO5m3j3gKrjJazvfzo/fAWgeTq2cjARooAQMB98uxCqm/m1mtnIwDoYbeg
    /tV1ZgRFUp+f4+ullS82UbTH3KhjIDdaYb+G30/WWdkzW9GtiwoYb6BvT7uQwAGFr5NwRN
    ybjzXM9yckprgGVSMly25wQ0PETiT79hoYHUoSxU/T56nxUZ1YVSWYFhZAQQ
X-ME-Proxy: <xmx:3Q0Ua3O5WPyb8FiFV1rEJv_67CuRV26up0UDrm4TuUwJnEMtBqHf_A>
    <xmx:3Q0Ua3R926KmuDzT9snShT7htRha6lnCgGscaWpRFAF2PpMQaCZvoQ>
    <xmx:3Q0UayWa6CWT4LjYeK1nQ9tw7y3y_FaYrTCHFrvbhWcXyoC-N-6YtA>
    <xmx:3Q0Ua4TCLyygR5UDc7aUJR_NeL2y4XKAYGpBD-wPXXEGfOwHhzX1Zg>
    <xmx:3Q0Ua1urKYI9hchYx6IKz5fnDnTxc3OXpNCwyUhhGn_8d_ficfAVXjjx>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D3FF2F60088; Sat,  5 Dec 2026 08:13:00 -0500 (EST)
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
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:40 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-6-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 5/8] bpf: Don't start a thread walk at a released task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

bpf_iter_task_next() can hit a use-after-free if a
BPF_TASK_ITER_PROC_THREADS walk starts at a released task.

bpf_iter_task_new() doesn't check if the task is on the thread list. If it
isn't, thread_node.next can point to a freed thread:

    release_task(A)
      list_del_rcu(&A->thread_node)  /* A still points to B */
    release_task(B)                  /* freed after a grace period */

    bpf_iter_task_new(A)
    bpf_iter_task_next()             /* returns A */
    bpf_iter_task_next()
      __next_thread(B)               /* use-after-free */

The fix used here is to refuse the walk if pid_alive() fails.

Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator kfuncs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/task_iter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10be..a5f0849500715 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1145,6 +1145,9 @@ __bpf_kfunc int bpf_iter_task_new(struct bpf_iter_task *it,
 	case BPF_TASK_ITER_PROC_THREADS:
 		if (!task__nullable)
 			return -EINVAL;
+		/* ->thread_node of a released task is stale, see next_tid() */
+		if (!pid_alive(task__nullable))
+			return -ESRCH;
 		break;
 	default:
 		return -EINVAL;

