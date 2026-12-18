Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623161;
	b=puMozv4sfSPAvpWdqcAK7ULkMYADcUa7gliJXysAqIHmeoKCGofcWUbr51IXkY9x0Y1R
	 QQAFibpa3NwzIdW/2A/dq99z7ncxTMnT2eO4+Q28+twLB3YeFGVxKDmTAORlOQ152jrAQ
	 v14JQ6CeSeu7AN/nvnzaUjJYaxLwbjtnY1eTNULwSnQsuQgWmV1vOvBa4rAC8yDj6PZVd
	 dEXLTWskT16NsBkMjGbNNfXpsCbUYyr/DDRMRw7STFjV8FvNiokqfyLObYe2q9veGT6cX
	 aUAkmO3p01fbqz14Qwem5gWJmX5GXOxB7XIkQ2AbFKf0T3akRb+g1SKAYUyL3osTdRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=T5D36xsLqtw+x0qOJrxOsbnonC/ptPUBtDvdcx7/+JA=;
	b=eR/DHUKE9qQLq5gPel8Ro4viTPBtuG2RC/glnyd2K1wc8opGoBXpOv87dWJTmE3cUnQp
	 mIsRoCcZfQDChOuLkqReK7Yjm+1ACzATZad8b29D5C/19U8Jk1z3P/nNxix+lozerIn5l
	 yik7Nv7/anX1jvtNgW045w0sa3HdHBLsqBHbXO57XKKX2sB1nlCJ2SwBwfvTHumH0+ood
	 YBW2Chsz9WW3Pl4FhVVAWJCy9HAsc6558eg0Sr3y2XQujfvpDdNuC55BTk9w2+5O+kNTB
	 uJYC4L7Zt+2E0Ue7Tlr3hvs1NklsOcmqUR86AL6T7fjuBQ5APzczWIGdec8BIMuZgmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=FNlx78us;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=uZIH4hwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF8D606A32D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 19:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=FNlx78us;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=uZIH4hwP
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBqr1U2893486;
	Fri, 18 Dec 2026 19:45:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=T5D36xsLqtw+x0qOJrxOsbnonC/ptPUBtDvdcx7/+JA=; b=
	FNlx78usf1dIWnTbu5pwgcOxJcEir9i+aGvqAvBFBamd/2rSQb6B08/o8RfsjGeL
	xk/TfXaMaEzh/EMeDq/J9/s/BV1OdbBEb58ukgOA5dAQWxmdd00SfcFVwU8Esnv7
	GFmZq3QkHvYkpEnPDQiO7fcvt0sIMN6kDPREYWffW3eWfDL3x5URWmY1k46uvtEJ
	+yF0jwMqy0a8id3Rj1JfFK4fyzCIWu9SJ0w+E9RL71IWmwgJ7lblHf8EwFmueJod
	UE7w/PxJpMQqfPjolqMST3z7lwDWc5nNIwvKn++EbU1CcrvuYF2FC9l8azzjN73j
	oWekugw1RYcpWgNDy3D8Nw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgygbar9e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 19:45:44 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJPeqK2483900;
	Fri, 18 Dec 2026 19:45:44 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012066.outbound.protection.outlook.com [40.93.195.66])
	by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jn95uc85s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 19:45:44 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B7bv8tkHCSPmqgEwoU7QxR8A3wfv1yR7AHj4c9wCQSCUh5FjX8lRmbiCw/jZVVJFVbkWtaBuXlK+2HeyGS+vP2YcC7s1JV1SDoJXPHwVycte/rBCT0QRzjA/A1VZkR8MUoFrHg1ga8FGkIDUPDq1rcGScUYwnvrCc9KdLUAie9KKR/KkxHUTL0M8MgsBKPNW2QFRHFzWOZlgtvM1SUytWtwA8B7wv9N4yftF24LiqJmnfhQNoWF/1HXO0Eqv4BH/+wW5XPR7Htbz+E3eCzDfKx0mHtsILzrfKaWvw87iQIA4OBCf37fA5Se1oHunELcIPSfuQ8HmZVLXNMA1uU4hYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T5D36xsLqtw+x0qOJrxOsbnonC/ptPUBtDvdcx7/+JA=;
 b=mEF3WmDDWscbi3LWcLl3krYR1qDMUfELIXrKP6+7ok6QR/t9RjxN5h413frWom2tzPw1ZNT/9EnLeiBFMB4AgICdT5l3NdB7nq8vRihFk+aB5kZS2pn8ZuGGL/yETMQeU7qNipwHsShCWnxo8zBbmssS880u7F8ublaLqzH4uMjRWtF/uHmOLu2UpG5zg9ptjPJulmrYhiPmi6zdhlb1/yYQj7Ao5Y2aQ1hGfMd7oLsA9rmLUQ/pq58xDED2NmP59y6VNGhKoCId0+LJoKJ3vY8qIFHaVYUtpcQhJ1Hb/a3QTEDzrrtCPK4gCo0YjQyinnoC/MwcOBz1N89pOkbuJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T5D36xsLqtw+x0qOJrxOsbnonC/ptPUBtDvdcx7/+JA=;
 b=uZIH4hwPM5zCJ+xrDqaVgAawgIPbD1d5Junl4m24Q8aDJZdLWjDrAl2BiiM8k77Pd/t5W6sBmf60YiFuTUM87ioT2+QbuPQA/TNZCsuqhxPuUbRu/9jf93Ya1b/l+oPZzExneL8D9jpWtaEN0R1TjD0P0vOre4PFXt9POU2iMhw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by PH0PR10MB5871.namprd10.prod.outlook.com (2603:10b6:510:149::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 19:45:38 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:45:38 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v4 1/2] cgroup/cpuset: Avoid allocating masks during partition teardown
Date: Fri, 18 Dec 2026 20:45:23 +0100
Message-ID: <20261218194531.43814-1-gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797622375.git.gregory.herrero@oracle.com>
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR10CA0015.namprd10.prod.outlook.com
 (2603:10b6:a03:255::20) To IA4PR10MB8469.namprd10.prod.outlook.com
 (2603:10b6:208:561::8)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|PH0PR10MB5871:EE_
X-MS-Office365-Filtering-Correlation-Id: 29abbfb0-a06e-4e8f-6860-08df5d3f7dbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261021123027099003|261028144727099003|10067099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|56012099006|261009223027099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	MsFPuuTz+fFzSXF4XXtKuPKzfVx0QZP/YkGVkYlLlx98COJ1sqyVevfLgRQJZLDmIe36Hj9bBVrWXJ6IOb12SScUKB1okWEt8k9qC5QwAnCyuvxJz0JD57eFmuf6qSK4ikpcS19PsDvzjXuHMGlbsDwER3bHf2l4WFVTsiRVYODh0I1nlUKZHb8lRmmvUx7Q/ysUv3RlAGFUZ2nxFx64Cn/ttSG0qU5CFDtyeW2Hj6PJblL5j5yFaA8ShmeNKuxDgNrCTaTJ9wMhRqQzCqm2YT3e2VLKMpIUlu7H0UPiP80ssydKqnNjtZxH0fQRdcn67XSmcawPuunP7Zg419HzmXrAnCRulK1lTeYOMjN+CnyXFgbl/HkTjzyVRK5WLY+iLnKit3yhDt0f8Z3N15cwoHy78VoAvVFZIVZwcbcNoYBttc1mcMqAED5ejRpzYritN63atKwZgr1TI1R5FMntq0adfpYb8rlgW51Z1TYlMHmCmPSJk64xkUFE/f8hKqOXdBqfbP6f//P5RczxzOl0CAtom5dtVaDc5T0/nGGcRoQ+kgVM1spGHa+VeMxyxmkFD3QJ4Wag0fDxl9BRHaiFRAF+wSOt7LyfgRmAX/Y7BJr756A6hGC5/YtbuWWoTmAiouA7JRKew8blVkGWSaClDuZqY1qV9azCAbvA+qyF81k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261021123027099003)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(56012099006)(261009223027099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2I3BXpsK2BKyrx44F3m4NDD8JCWJKjZI8cNBy19FWdA0kfuRs/aRfFEOLvis?=
 =?us-ascii?Q?77WhEfYUkxdYD93vYek6FA+bAP5pBLfwCqT302+XFJk7bf30z7Dhs39HEAtR?=
 =?us-ascii?Q?NqBz3uhjpK2vHfUUOngpfYqudlHGMF831mqiLTjKijvs9XkU0eufCed+a4HU?=
 =?us-ascii?Q?L6Pg652kdGJYduq20LtgNvDB2AybLnLawNUjmGbkWFptaJztYluQEz7S9BFh?=
 =?us-ascii?Q?yUdS/VWDBi1myIBhFLx9YBN4oYvgzS7c9tocpfBTjrzeA6YeeaLxkvfa6e8t?=
 =?us-ascii?Q?KTmIst0VZJwL+k4GXHUdx09AkJqZFvv8qdY/tI/tkDme93pccK0Myw5oR+kI?=
 =?us-ascii?Q?rRKyFkGXSMq/dvkUzoCXZ44o+7eui87m6HXAEGdodYVRtIzbiq45kIyUEW0E?=
 =?us-ascii?Q?6FMBggrIyg4KkyCqxweljYj+1cJvLNcee1ab3VMW7MzvNFk866yP2NSRAzgg?=
 =?us-ascii?Q?1HXx8rAzqgiRnnip5e2bz6Td1wz0uWKinCZuRKBuXnU4BMmdP+pd1oXIpEZB?=
 =?us-ascii?Q?UD5XD2Cyf+oU5lQvmn0kOSgTuV/3oK21TbRgo5cxtKf5OMCtaTPIY0meukVE?=
 =?us-ascii?Q?vb1ZVQfXShXbJqSRIUjwL1jD3td7Xt4deSlkoJAgBVEJ7CNyfNuDozEKxFwL?=
 =?us-ascii?Q?+pwNQhYFGe7liBzUHji4fFSKkjFGIB0GPlAmjNy9wypkesNxhxvtJCn+6ZOi?=
 =?us-ascii?Q?moNskVEEmz9E96iR64OdOW5KqwBfZtR6DXFw9uP2OBKFPJ4hwkDvyNBq2Hze?=
 =?us-ascii?Q?ZX8cEUe6BCGUt0dfj8Kd3th2BY+MEN39H4dwCweAr11luGoqGWH7MF+TUqXv?=
 =?us-ascii?Q?MZ7ESZyJQCw1Wta7yuuPW/uJWjS0OH4PWWU1NtubQybrh+LMSXVIbvdzRxQU?=
 =?us-ascii?Q?en4EVZ5pIGOoXrJupGqioPoXJs4+48WYtwPoGgBCWktrBiEvrI5Lamverr+D?=
 =?us-ascii?Q?o6pZc1pxVxGNThgiVHhaMzvUONRO2oA4p5JWxNxjijTXG0VKlxslBzpG9Jum?=
 =?us-ascii?Q?f2OpzPx983IFV0q2D1p5KoIUD2MNsTYSYB/JtyVKpa/7StGaFSxd7kNuF7vu?=
 =?us-ascii?Q?gvQlMLBN7OXNeSKnP4rqwoUv3yItv88tUDC+dEQ/wGVZuNT15m8CpRQ+GXqJ?=
 =?us-ascii?Q?B1lIbDaEFHwSE6HaEiCZU90vQgiwvR+P77oyATF6a4GakGvW2UyR4m/v0930?=
 =?us-ascii?Q?5pDz09C4CHwWOqfprVmWuxJWJWBKtIeMOlcqgmQem1A7uoThqbWgvezuTsfx?=
 =?us-ascii?Q?FcanRJDVwqqrG0WKwPzzJ6uc2Wf4M/s67z21ANGpJB/Xt+I9hcvnPyLu0yL4?=
 =?us-ascii?Q?ymCOYIKJW9bi6NMUNFjm1odVQm1ewHWYfq3TZbqgCd+vPDqvstjXaAYsvaRk?=
 =?us-ascii?Q?lY20kUR5ABNHH8IxtRMEbrj1I154q0Zzb2sLN8Ula7qfkUDFLR1RMAHKciMY?=
 =?us-ascii?Q?k/qfo9i226cT80ucXbKA8LTFoA0hwy3J1NcSnymgn32kNZ/dVjxrFNkrtAq1?=
 =?us-ascii?Q?T1pgfyFLVvsmuY0opJGeL4NciQ9Bg07N6BMePhFHtUpmw0+dJx4QKWHJ9q6F?=
 =?us-ascii?Q?Q7TdRk+gZZzuOXSHQfuLP1RKVCEp3cm7eV6rlidJnafHh2a0rbyWsahN0FUA?=
 =?us-ascii?Q?PUPBxfVnlyTaDlJPdiNAyymuYcC3uwGZTNJVVO2NeAj7/InasYubsAPRj1Kn?=
 =?us-ascii?Q?H0zj8AyGZbwyBlEmS6BuP2JXeAdyDpiOi2exCAhDv4itRBu7xgItatrTwXnV?=
 =?us-ascii?Q?HstqNq49xk7AOOi76YEE3t+/y0FVK5o=3D?=
X-Exchange-RoutingPolicyChecked:
	XB1PFxmcsK/Zrh7FKZxyAasSsRm3GIgLc2WSDk+RI77PshH2u3ugrhpI6vrz9aVZU1TVDJsT1q4owLAZSyhKrt049/XLcnt2gFFYzzKdIMKW7Vk0GSGtJKobiGsslJehSFA1VHLMTFVbLOh/+LtP04uXM/4nqGRZAqHo4pBH0kH/4yFDPaDlMxIJofVmPh/PIQnGELHKtZyYO1MYUVPiMi87k0q9Bj2FiZaaegG2BGRSdSkXG3pqeXFYd/4vgkFgFxB7MpVOu7lwiURwUvaEDlLhGGeWIa84sEgW5lr+nxq9L9dXzhsYPbaz9Z612jcUNiTwETzjPoo/1tIZl3a0lg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	meIudWB7upNGRMN5d0PxbeMh4F06jAvzfM0Vp4yRrzTrnFomnJ9WQQRgNkMTswm85j7CMk4XAN1EbFlZNbLZVY2PgyOcJZArGsMFnKr0MM+uKSlsbvKjKZEU3OEhEiZT/Fw9w1Y52U02XNSdOs+sMN6LC0k/oCE+dtK8JJ12qUGMW2K+nxNciMNrgjGML3LdmwJRT1QNwcKVMSbqk4727FILJe1geIwubbzdlX4WqaRq0jk3rcSRw9fUN8NPyu3TLX7QvLOpYdfAa2TpS75RWQDiXPULO7ORtBbpvIrcwXkjq5ZnQ8P5w2XoWItXc2IrdFqLJfO7TRW9i5VvazW3UB3N9PY3AvpiEdoFXiNjXsKtJiRMMIc9epnDDuh7vW/kjJPyvHwIrTia4kHhaEBVQ3A4f7mZFN3PGuxgRLbA+e2zdbor8PaYU3+ePqzxl8J0AJfuMNwxJgsdZG0WCaKKTpQn5H1L0oIam+achAzT1UentR8bNO64/qFmcJTAM02Oo59eUfgdm296miA/hsXWJsgWskGE1ONpZ1eRKO5JdVCtPmC98ggL2ozR4EyuRnCvDGLz6U3xE+zdoBs57g7Rsvy4of0gSrtoQ4WoqaZLBRw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29abbfb0-a06e-4e8f-6860-08df5d3f7dbc
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:45:38.6615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tWgCJpEda7+6HH2WpmDuISQSmiAMt7LJmuoNZmcDaCIb9BGxdrzKaZWvFiuOh30M4nPTrQ1anCJt+5Nw0NUeIC82NmPqOLRWyGxTmD5JXRg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5871
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 phishscore=0 mlxlogscore=999 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180078
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfXz/8n3Efowzwi
 S/Y7wAj3QRAaFGkgimtF8VlFphKoZUlSR9sKtt0JO8EjxL558RAwhdbcK+sBlLW+gBIre8EtDah
 y6JA/g4eaKtnOWTy9Mo5ztLl65SkXYOm33oNBRUXHzq2RUrI1vWUiGU5aRkgw9haDfCsdlgMmHd
 lC2i6j6eZgXbw7BuZr/ur26KsBoxcFkt3X5sZhqtTXFNBeb8IfjFshasu5niEWwcKCwQOUaFjv9
 rlKyptPln2wbz3OSoqUZE/QbbbkFMHIAEsJMqEoRf3biiFGlLOM7Ntf2OgGAoxlqB0lpi1bosmE
 L3VTYwDfuNxVE2EokbpZgdJlLL3aEvFuqc/asdCqFt0P4uPUsOh7NF09LmXhVR9kI0RVJdBcYOy
 bF4oiDT0BjQ5IBTrieKIB7yVq2k26UX4I7X3Urcx9m0HD4th5R9khAwGj3y1buw/j7umL7cziQe
 vbmfGP8o7Zd6rbxFc+w==
X-Authority-Analysis: v=2.4 cv=d/5gWhjE c=1 sm=1 tr=0 ts=6b258d68 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8 a=WnRm-Na99LwZi2WQxt0A:9
X-Proofpoint-GUID: Z0CMJKvULNM_MstLWrkzGI1mRb4_tKCw
X-Proofpoint-ORIG-GUID: Z0CMJKvULNM_MstLWrkzGI1mRb4_tKCw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfX/ek8TDzdajLu
 SX6CEiICt4w7AVGixUB6zup7FOrADYbPCp2u5VNa7YEW5ZZshn4dty5qeLXdoUVO5avZk4pG2TS
 KJczEb9BMjzUROooas5wwCnGvJKh26tB/EQvOdVWDaxs/lGVHTjz

From: Gregory Herrero <gregory.herrero@oracle.com>

Commit ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
added a partition reset to cpuset_css_offline() through
update_prstate(). If allocating its scratch cpumasks fails, the reset
returns without releasing the partition's exclusive CPUs. The offline
callback ignores the error.

Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
partition and dying one") moved the reset to cpuset_css_killed(),
which also ignores the error. With failslab targeting the first
scratch allocation, rmdir() succeeds but the parent's effective CPU
mask still excludes the removed partition's CPU.

Allocate the scratch masks once in cpuset_init() using alloc_tmpmasks().
Reuse them under cpuset_mutex and clear them before each use. With the
allocation out of the reset path, make update_prstate() return void.
Partition state errors are still reported through prs_err.

OpenAI Codex assisted with the patch, changelog and failslab test.
Sashiko suggested using alloc_tmpmasks() at boot and returning void.

Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
---
 kernel/cgroup/cpuset.c | 42 ++++++++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 089f22e4a71a..3fb2f267af00 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -225,6 +225,9 @@ struct tmpmasks {
 	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
 };
 
+/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
+static struct tmpmasks partition_tmpmasks;
+
 void inc_dl_tasks_cs(struct task_struct *p)
 {
 	struct cpuset *cs = task_cs(p);
@@ -2936,21 +2939,22 @@ bool current_cpuset_is_being_rebound(void)
  * update_prstate - update partition_root_state
  * @cs: the cpuset to update
  * @new_prs: new partition root state
- * Return: 0 if successful, != 0 if error
  *
  * Call with cpuset_mutex held.
  */
-static int update_prstate(struct cpuset *cs, int new_prs)
+static void update_prstate(struct cpuset *cs, int new_prs)
 {
+	struct tmpmasks *tmp = &partition_tmpmasks;
 	int err = PERR_NONE, old_prs = cs->partition_root_state;
 	struct cpuset *parent = parent_cs(cs);
-	struct tmpmasks tmpmask;
 	int parent_prs = parent->partition_root_state;
 	bool isolcpus_updated = false;
 	bool disable_partition = false;
 
+	lockdep_assert_cpuset_lock_held();
+
 	if (old_prs == new_prs)
-		return 0;
+		return;
 
 	/*
 	 * Treat a previously invalid partition root as if it is a "member".
@@ -2958,8 +2962,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	if (new_prs && is_partition_invalid(cs))
 		old_prs = PRS_MEMBER;
 
-	if (alloc_tmpmasks(&tmpmask))
-		return -ENOMEM;
+	cpumask_clear(tmp->new_cpus);
+	cpumask_clear(tmp->addmask);
+	cpumask_clear(tmp->delmask);
 
 	if (!old_prs) {
 		/*
@@ -2999,9 +3004,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 				err = PERR_ISOPARENT;
 				goto out;
 			}
-			err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
+			err = update_parent_effective_cpumask(cs, cmd, NULL, tmp);
 		} else {
-			err = remote_partition_enable(cs, new_prs, &tmpmask);
+			err = remote_partition_enable(cs, new_prs, tmp);
 		}
 	} else if (old_prs && new_prs) {
 		int parent_prs = is_remote_partition(cs)
@@ -3031,12 +3036,12 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 			 * invalidated in update_cpumasks_hier().
 			 */
 			isolcpus_updated = true;
-			cpumask_copy(tmpmask.new_cpus, cs->effective_xcpus);
+			cpumask_copy(tmp->new_cpus, cs->effective_xcpus);
 			rcu_read_lock();
 			cpuset_for_each_child(child, css, cs) {
 				if (!is_partition_valid(child))
 					continue;
-				cpumask_andnot(tmpmask.new_cpus, tmpmask.new_cpus,
+				cpumask_andnot(tmp->new_cpus, tmp->new_cpus,
 					       child->effective_xcpus);
 			}
 			rcu_read_unlock();
@@ -3051,10 +3056,10 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 
 	if (disable_partition) {
 		if (is_remote_partition(cs))
-			remote_partition_disable(cs, &tmpmask);
+			remote_partition_disable(cs, tmp);
 		else
 			update_parent_effective_cpumask(cs, partcmd_disable,
-							NULL, &tmpmask);
+							NULL, tmp);
 
 		/*
 		 * Invalidation of child partitions will be done in
@@ -3074,11 +3079,11 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	if (!is_partition_valid(cs))
 		reset_partition_data(cs);
 	else if (isolcpus_updated)
-		isolated_cpus_update(new_prs, tmpmask.new_cpus);
+		isolated_cpus_update(new_prs, tmp->new_cpus);
 	spin_unlock_irq(&callback_lock);
 
 	/* Force update if partition is disabled & update effective_xcpus */
-	update_cpumasks_hier(cs, &tmpmask, disable_partition);
+	update_cpumasks_hier(cs, tmp, disable_partition);
 
 	/* A newly created partition must have effective_xcpus set */
 	WARN_ON_ONCE(!old_prs && (new_prs > 0)
@@ -3088,8 +3093,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	update_partition_sd_lb(cs, old_prs);
 
 	notify_partition_change(cs, old_prs);
-	free_tmpmasks(&tmpmask);
-	return 0;
 }
 
 /*
@@ -3582,8 +3585,10 @@ static ssize_t cpuset_partition_write(struct kernfs_open_file *of, char *buf,
 	cpus_read_lock();
 	wait_attach_done_lock();
 
-	if (is_cpuset_online(cs))
-		retval = update_prstate(cs, val);
+	if (is_cpuset_online(cs)) {
+		update_prstate(cs, val);
+		retval = 0;
+	}
 	cpuset_update_sd_hk_unlock();
 	return retval ?: nbytes;
 }
@@ -3923,6 +3928,7 @@ int __init cpuset_init(void)
 	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
+	BUG_ON(alloc_tmpmasks(&partition_tmpmasks));
 
 	cpumask_setall(top_cpuset.cpus_allowed);
 	nodes_setall(top_cpuset.mems_allowed);
-- 
2.56.1

