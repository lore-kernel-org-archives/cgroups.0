Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829448;
	b=DCs4NIj750qAdi/gQCdgS9nI5KFq+98La/rVyVy3C4T9RrfQw898gOaDHkbRDYimGbEM
	 MozgyIq9w/66UWbTC0vyWuk5TrZG/3zq5rVfkz0PnBt14oR2sWKn6OCx6MyEKjZDrrhpb
	 e60Ak791k7C/1mxzfy2KeTcC0G2VifKAwOs1fzUs34IY/byuQOsUC4Opzh2opAnv31li2
	 hiDKdvDdWaiyB4xDXSryfl7G38Jt1OKkQFJEASyDRCqmK2oOTqol+ZM1/OVlUEKb/z27D
	 Ku/fSRJmtHzvb5fvPGRcKDCNwp/vDqUNkmC/X503QQK6QmZ1DH1XjgaEKvwCElLP9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829448;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=LNQb+RqJohxp04QSIxr+Yg8T3WlRmOWFYfioYemkgHE=;
	b=GvVStkqiSTVB8S8CRZRPff9dKfnYx0LvETUUBGYi0HsXY6pOIfW9l46b0NKUZbI2miti
	 MjWACNJo0GoCKzrEu5jfhd7zM5SoHH1wGMh5KMOacN96nckdOOWusejRWRG9jmrXoLtnI
	 y+UhqrO7zsaTUVIziGXcjmrbxMaZcIE0nuerX+Fvqy+4PB5NE6dETd+Sj2Nhf6ujsfwY6
	 JXtbi6ik+kXZzmwkkEnYe4q4Y34ZMYttDfUztvHpTb9Q1rgLCu0NsfYxOJAVKZIZneEOq
	 ywVq2zoPpHCyJ2A2GKtpJ/2pBvrk0w1f1kiNal2QqcI2tPABdDppjMclCBvM7DTa/kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q2JWR1NA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3CC606A32D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 15:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q2JWR1NA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796829447;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=LNQb+RqJohxp04QSIxr+Yg8T3WlRmOWFYfioYemkgHE=;
	b=Q2JWR1NAO5ztm/E3HKsLtqIA9E8lZ78XQFT+szJ2bvBMAOY4+8x1W+Nj84iyqjyZyKq5zs
	8aC70MFnvBAYyV3C0M69t+VyG1LeSXVoWA0kbG7xO0UFic/LD1r2r+Q8KSY627ZmvDGLXI
	u8T6m0QCG9DCrp+oieLCOZd0Eaeg24o=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-74-HfHyiQQpN3-WPUd_BAuC4g-1; Wed,
 9 Dec 2026 15:17:21 +0000
X-MC-Unique: HfHyiQQpN3-WPUd_BAuC4g-1
X-Mimecast-MFC-AGG-ID: HfHyiQQpN3-WPUd_BAuC4g_1796829440
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 19DF8183C2F6;
	Wed,  9 Dec 2026 15:17:20 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id EAFE6BA4;
	Wed,  9 Dec 2026 15:17:17 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 16:17:19 +0100 (CET)
Date: Wed, 9 Dec 2026 16:17:16 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>,
	"Paul E. McKenney" <paulmck@kernel.org>, Tejun Heo <tj@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, rcu@vger.kernel.org
Subject: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-ID: <axlw_LXTGRZynZLK@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Add list_next_entry_circular_rcu(), an RCU-safe version of
list_next_entry_circular(). The next patch will add a user.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 include/linux/rculist.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/rculist.h b/include/linux/rculist.h
index e3bc44225692..b50175d07709 100644
--- a/include/linux/rculist.h
+++ b/include/linux/rculist.h
@@ -422,6 +422,28 @@ static inline void list_splice_tail_init_rcu(struct list_head *list,
  * See list_first_or_null_rcu for an alternative.
  */
 
+/**
+ * list_next_entry_circular_rcu - get the next element in list
+ * @pos:	the type * to cursor.
+ * @head:	the list head to take the element from.
+ * @member:	the name of the list_head within the struct.
+ *
+ * Wraparound if pos is the last element (return the first element).
+ *
+ * This primitive may safely run concurrently with the _rcu list-mutation
+ * primitives such as list_add_rcu() as long as it's guarded by rcu_read_lock(),
+ * @head cannot become empty, and @pos is on @head or removed only via
+ * list_del/replace_rcu() within the same RCU critical section.
+ */
+#define list_next_entry_circular_rcu(pos, head, member)			\
+({									\
+	const struct list_head *__head = (head);			\
+	struct list_head *__next = READ_ONCE((pos)->member.next);	\
+	if (__next == __head)						\
+		__next = READ_ONCE(__head->next);			\
+	list_entry(__next, typeof(*(pos)), member);			\
+})
+
 /**
  * list_first_or_null_rcu - get the first element from a list
  * @ptr:        the list head to take the element from.
-- 
2.55.0


