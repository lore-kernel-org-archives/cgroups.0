Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.140
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797357382;
	b=uyZq8D5UZjOe9qIE7msrstQei0dy/T/RRGAYwbdJYSnv1iJTqp2G0pIr51w23ue3vBA4
	 jRkzKKHHwlLeKAUvXHGkshQ08ixXuHWI7nh2edSU1SxMuIQ0e7F4whFrZ19b5+MfviUhB
	 TkNi9BKIhtzO5vBf2jF8bNFPvjSp7jz00hK6r8YoN7sgyXb21omAxbTvf8o8rVHJat73m
	 1TmkqVLSilLO4XDe+EzNrfwAANKPHKnJ6ve44ymGU4KjI4ZNWNj4quZkMzQfvzRHbFcWz
	 Vh33DRiM2DQckYLnL0YkvcJc8CyALpxHwviFVXMNHWZwZnFCRXwsm2wTaZRAOqL/1yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357382;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=A8x/haA1B2AzmnRAsMFO7i2JUX8bKtXaNbe+Ma6ZcKE=;
	b=RYE4WWaFhUT7YfQhDQ0iCyrNIgUDVembMhhEqq8aLy5508jZBMIWePPLDkXhcnY8zTJG
	 ou0mS3PaUJssSUzJZBFjGoeZ0Z/klmtKaOq0exFA4wJ4E1nTKQ1c1B5o7he4hEnvEGa5A
	 eksvebD9UaAuD8VM1Q+FF1Fs8vYRIPo9UHGd31vx7P4qaWJBtxGoVafYycpGtmbBBs5+E
	 Y+zipcOfxscYZaSWFrGU9lsBP741iLBpnHraY82/h2/GgHIZT4B+EU7jkBVQT8fj3Fr2k
	 ISnBfiOdPCXVMcoy6r14nD2WP/wxqoBs5oEiqDPH8Z2dC+Mt/8qWLOYgMx0esq4ll8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=GoKSyD3n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.140
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020140.outbound.protection.outlook.com [52.101.191.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD8B606A31D;
	Tue, 15 Dec 2026 17:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=GoKSyD3n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bg8ny3ZgEg0FgjjHz6Dt/vM/qk/YjdA+js1EDfSu6Q6iDqKPfgsJZ80tFuTSIFcmUOlJ1FfP0d0hmTOLejz3M+q0gEfFI6qYyRQJOdF1rbIlVjJw5t8XwvkbOfmjpEPelvEvvxDSrkdkQq+AYVqbd5VeBvw6o+aYemiWNwQxMJJ6DRLa4UIVZ+J+z6wmraoTKVCPHP+ZdeeIos2muGMnJc/AHkwhDQRyT6Pn3F1uELx3p+f12j8665ucF3LnHjiOnOT4JeAcQcYlzSSkktjjV7HCPKQLJnkadvIoADU9DoGlQu2Qj4yrzPC7RmiRTw593srHRXf1QY5UVHejdiWbQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A8x/haA1B2AzmnRAsMFO7i2JUX8bKtXaNbe+Ma6ZcKE=;
 b=UDGd2zk5fwmJ7G+9TpKK8PhCXjpeEV5JUXd3+XMhf9fy8ZOBw3Esp8ToqPk4jCOArzhWXtsLfsAEk+Q1lauxjfA88q/uIWPWLhhEsmLut4Fr72WiFAhZk060Iy1J5smb5N2GIFyX73cTN6jRXzh8k3Yyar2dfo7WDaV3+qORUXmnFx13onUOGMOQnk4X1oZpJf7DW2BHfGo0KJCAu4I72upJgcFaM6n+DYWsHSlE0eBifD/1lYFPHcoEH2YR5DBSCFMVXSGZMzZ3db6KzPDq9HeMiAa7mat1pr2F9JmgHMLm1m6AwkswYseBG0EL3m4BI6v283+IP5ghul/xrj10Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A8x/haA1B2AzmnRAsMFO7i2JUX8bKtXaNbe+Ma6ZcKE=;
 b=GoKSyD3nqDpTRE8Ny3va6tzER71YI+ZtkDXSl8FLgMEjCGozTwefE/rAr8P6jUJ1gWtfqCjii63sncH5TXkgL/GYvxWREoUc/yrcARBqXhJkCs5JcuNvBGeO0IL8mpXluimKQ79AeH/UfmkBn57uLwpS3AeLmDm5IBRZG/25XGwDVJu8WkbnO24pOOSgy2L3GmTQ4C1/OHGngK/0ria4lf9GsAGe6JIBYqn5DQUZJ7l7HEcgIHFU60OfM/9f1ws+SZKRdIUi57p7nkCKT5liXIhM6dudF02U+4ckMdwv26GmS7LinWFnwEbmN28HFqkqo99Alfkm4UWzT3+wd7/64Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT6PR01MB894647.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1bd::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 17:56:17 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 17:56:17 +0000
Message-ID: <104b061e-4d0c-451d-9ce7-a76c42c9be14@efficios.com>
Date: Tue, 15 Dec 2026 12:56:16 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task
 boosted while asleep
To: Juri Lelli <juri.lelli@redhat.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
 tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
 will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org, longman@redhat.com,
 ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 shuah@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 parri.andrea@gmail.com, m.szyprowski@samsung.com, kayracizmeci@gmail.com,
 weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
 <ayFvF3WjBrPnx2mo@jlelli-thinkpadt14gen4.remote.csb>
Content-Language: en-US
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
In-Reply-To: <ayFvF3WjBrPnx2mo@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT1PR01CA0115.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2c::24) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT6PR01MB894647:EE_
X-MS-Office365-Filtering-Correlation-Id: 57773573-2fd1-4b8b-038e-08df5ad4b7f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|4143699003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	Wx8R6LQUiwsGF7PnY8uEmYjstODfASKMdodJR0oCHciGf/gEQ9Nsscd1qZC1+jQLVH1PRwRBJcINBPdHprd2tVwTvVc2bFd5EzkapR5fpBC1+GpoGnz1M1VLhaWDhNyWHI/tny+LVPQz5pdxEqYU9t8d1Bd2SNIk/3Xr0LGGN3+eXIWJrPortbdS5k1KN3d7B4rBorr8wirebAShAIJH1uWmL2ZTn2ZRO7Miw/F1DLDPooOUQRo//i9nr1li6aQs1aT62R48g1hjb9U05X+9oHNmOjVUj1Pk9odf2l1AaVcAww4W8YmBFhDpjTiPekNBZRMfu+Df1Af9du6bCoetCt6iBppds6P5aBxJaWZDm/AaIMzcAWLyDkEh8HyCBDir/eRaiJHx6QpZFks6uGrqIH2TxCvTZKkKcZM2gg6hra/Wfj496g/6nPCjuDW8zmCpp7lzxTQFkiR0kOr3nuVHHqVShuQHgTLQahMSQ2u7SymqfWk7Q7mJrgjtF/Da7HJPIe5B89wzU6w5VlK8IHgELJ3ieQLJEBQ7fE9IJo66KKDvi3CoiyZA2vATIyhSlm5qXeR1myVaSbh1TH506dAT3RIzmpXyXiUEvd/1wjHmpcE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(4143699003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1JSM1RPMmpmQnFJcUtnUFZuK1NibjBGcTduZ2FaNGQ4T0szRkMwUVExY1hR?=
 =?utf-8?B?ZE9QSE5OTWhhZEJEd0s2eHdiWEJZRUg1NVc3SVBIdHNlSm96TkxFNzdtQ1R5?=
 =?utf-8?B?aG8rY2R5RHdmbklGZmhPajg4KzA3Nmw1UGZjcTRqZkIwdXlpNFd3NnJaT2N0?=
 =?utf-8?B?bXBTemhwWW1GK1UyNzVjZk1oWTRCUDluYU1mQ3lVVEFjczJnREdJeldDcS8r?=
 =?utf-8?B?b09mQmFKMElVUXhYNHBSL0hOR0hkKzlLMjIvRlk0all0Y2tCZVhqV1lrT1ZT?=
 =?utf-8?B?OW1pQ2ZQbFRWZWljblNwOVMxcHlhWnptQWU1WGNyQk5UcXB1QlowNDlNdlBX?=
 =?utf-8?B?VXdpOFErTlNJY25RVXpPZXBIU0Yxem5BZFJBeEtJTjdlckJ5VVByTWt0T1Uw?=
 =?utf-8?B?ZUwwRjJUeGk5UzZmYjlnVXBYRFcwUTJyZW1qOGI2amVSOU5Qam5kUWlWQnQy?=
 =?utf-8?B?OUYycGMrQUIySUtoWVQwVVFBR1VMeFVGeHpZSk1PMWsrcm4rS29RY1h1Tm85?=
 =?utf-8?B?MnZoZFdPSW1sQnI3TzRkSy9xV05QdmxkL2pEcWxMeFo1WmsrYmh5T1JZNE9R?=
 =?utf-8?B?SlNYQlo0WWwrQUdjakRoRjl5OHRBSXExclp2ZFEveXN4U2V6UG40ZW5ZS2Fy?=
 =?utf-8?B?b3ZOaFVuNDFSNUVmZlJEMEh6RTZjU0pQd29NaDI4ZEdkaGVDRjh3SFFPQk9m?=
 =?utf-8?B?YVFaQS9iOTFqRENzTXMwU3Q5dDc0SmpiMENjQm40MmZpV0xZVjFCbVhkOUFQ?=
 =?utf-8?B?blQ3Qll5VGhQbzFWd3p4U29iMHQ3YVhSM2tGNkdCdzNoNy80ck9rK3UrRGYv?=
 =?utf-8?B?cUhFZW5KT21YZVVsN0dXV1dCc1R1SEJ3RHU4K1pVQTk0czhwM081a2Z4WHpF?=
 =?utf-8?B?ZjZ2bldsKzhMbTJYYTRRQjE1NlJJVVVTYjVjT2lBbHRtWHAySXpadDlSS1pk?=
 =?utf-8?B?aGJEZ2NrdldpWUltdDVkMFNlcVA5RkNNaDFVMUJqbytWTnhZMFBWWFMxRDJG?=
 =?utf-8?B?YjB5RG5jUzJPZkswR0xRTEc5L01LRUhibzU2bDdISXV5YXZTTm5GRHEzbHE1?=
 =?utf-8?B?NXlIVGZXbjdvT1FpaDBUV3BJSGExN0w2STBmRllXRnRRZEF3Um1zSVluSzht?=
 =?utf-8?B?U3lFNERIcXFncUhxVGh3eTRGVUpPZHk4c1gya3hSVld3RW8vQVJxUXlRcjV3?=
 =?utf-8?B?dnZKMW4yckNDNG1WaE5NUWxYWjVGcWw4dTFYMWRDbUUrVHN1RlFwczM4VnVm?=
 =?utf-8?B?T3MvbTVEYXgvckp0dDF2MCs2ZTNsSGhkT0dYdEhha3h3YVU0Qk1uK0IxTjBq?=
 =?utf-8?B?KzdNZ0d3QXJjWFRDS3lhOWZiMzJCeFlvUVFienNSdHVCcEJlYVE5R0NjaFhQ?=
 =?utf-8?B?aHZwRTRQMVFSa0VEM1BiaVZPU2pKZGQ4V1JqbUV5d0d1blREN1lkN0VsbnpW?=
 =?utf-8?B?eXlJODNnWVdWb2VwNWgvRUFkNThUc2UwZmtLS2tDWFh6UzdIcFlISVF6NVVx?=
 =?utf-8?B?VXNLaE1UN0xXSStnTzFWR21zQm9vMnBvVXZ4ZTdnTjFCWDRsb2VtNGc5V3lZ?=
 =?utf-8?B?M2NITHFsY3pON3N2clBXOGllY1ExcEd2Vmt0L21Pd29rNUtHSy9lNlc1YllL?=
 =?utf-8?B?Z2lDTDVvdi9aLyswY0hUdjMvWFI3Sjl3SkVFOXBZQU51WTV6bnRISnl0WFNx?=
 =?utf-8?B?eWVGa1JCOHdYUzl1ZnVjOFBHYmlWRVc4U0hoTm83UFk1Z2c3UnBhNWs1N2Vq?=
 =?utf-8?B?ck5DY1I1YWJJeVN1SXJoNWdMd0kzZDE2SVh0alhxT0hsMHVGdEFvcWpTUGZn?=
 =?utf-8?B?aWMvNytnQ3YzR1RDT2FraUczU3I0UkpTN1Y2K0pNSndEVTZDZGFGdjRSVmZ6?=
 =?utf-8?B?QmRpSnR1M3FUZWpOQlNoQjVXdlJ2OXA2MHZtRDFLSmRoeEpPa3V4YXBmVURu?=
 =?utf-8?B?WXIyTlZqWWtlTmRZRHNSSXJieE9hQks1SzhIZ1NORG5MK211YXlTR21qNmlD?=
 =?utf-8?B?Q244bUgyOWxOUTk4bHlsNFF0SnBWS0FUbzZHaDlZMklZK05Ydnh2c3NFL1BR?=
 =?utf-8?B?N29xN3N3VTQrZEVnbUs4a0srMGMzcmRKWE0zQkdpZlFtakxNd0dkaHNzT3c4?=
 =?utf-8?B?bTd1VkozaU5xMU8zT1RWZU9aTWlBRnArQXNFMmpTTXlyd1A2K3JRM0tDQmxT?=
 =?utf-8?B?bzM5VFp1TGN5YTdnaURGMy9obUFpY2RoTjhweUlsVTF2N01ZM1N5d1U2MWpr?=
 =?utf-8?B?L1pjRU1DTENQOTJGVmZsS25FNGdpSEJIS3l6V3RkdmVCWjkzR29NbHV1eUQv?=
 =?utf-8?B?SHZDWE95VytmWFE5SllkYU4wcUZNbDd2MitnRG1IUmYwNHlxZVRudS9zZyta?=
 =?utf-8?Q?kebOOjdlVr3w2sM86vQUCwyaBmbrawOX9OQ+P?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57773573-2fd1-4b8b-038e-08df5ad4b7f4
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:56:17.6546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lCUZ8Pm+Ct2UZn+KGs/RbdwNEgkPFnt8M4vRUyIpTx5/rLx8y2l6d6bCc4jElZepy8ksjaCEPIzMmZFoAIwElLRE5o8t+hjl+x0XQIBPuow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT6PR01MB894647

Hi Juri,

> This looks right, but the race seems possible on tip already: a
> boosted wakeup lifts the throttle while the handler waits for the rq
> lock, then a deboost and a new throttle re-arm the timer, and the
> handler refills the task early. Maybe a separate patch with its own
> Fixes?

Yes, by reading, the race is there on tip too. The check does not
depend on the rest of the patch. The next version gives it a patch of
its own, with its own Fixes: tag.

> I wonder if we need a refill here. For a queued task, enqueue_task_dl()
> handles the boost by lifting the throttle, nothing else. Could we do the
> same for a sleeping one?
[...]
> No refill from the donor's parameters while asleep, so it would also
> take care of the overrun point already raised on this patch?

Agreed, the refill is not needed. When the timer fires, the deadline of
the task has passed. So its wakeup starts a new period: with the
parameters of its donor if it is still boosted, with its own otherwise.
This also settles the overrun point, by reading. With no refill from
the parameters of the donor, a donor with a small runtime cannot push
the deadline of the task out.

I tested your change with a reproducer of the diagram in the changelog.
On tip, T never ran again, in all 8 runs. With your change, T ran on
time in every run. I ran it under KASAN on tip with patches 1 to 3 of
the series, and on top of the whole series: with and without proxy
execution, and on PREEMPT_RT. The patch as posted passes too. The
deadline selftests pass with your change on top of the series.

The next version takes your change.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
