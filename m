Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA44C606A32F
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 16:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iNUuddSG;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Mj5tvMQM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H+yRrEBiSV4pHQS17Lc1CDI4bwaXkCEmgGWhT51uVrw=; b=iNUuddSG4ULrIx8TdmOuO1q/G7
	QNIi1Lt1mpHOfEBKtKShqrV2C6OyGEPgajyecz6k8RV6R4f7T1JkwwsrNUFegrdS0kkPaqbAAnoBn
	UIA9xD+WQAEpGqMzILjq3emQLWbGWFeygV6eKij3gRrIb2IM9LkdwpBOMP00rHP0dRbq0LHX6crh3
	iu2YQuC25CFqpsvO8PwgiMNm1AvVA3n1JVUno2VBiPylblTaT35/Bza8ng29VPJSvp8x548mGsnac
	4nlek4+WQmy7Iqy4ZHQJoi89QGNbVCF1WdrSocYz7BdmfV2pkiWkld8fgUkmkNZTa9+Z4ysQlykNH
	yK9guPdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgaG-0000000FsnF-330S;
	Thu, 10 Dec 2026 16:01:28 +0000
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgaD-0000000FslC-11in
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 16:01:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K3ThRX+JygSkVj9eAZpdwEz/iHRfaJhHnn7X7uvdktdqbx83IvATOByB0ssGrLc/6We8RwlVs9TJ2T87yxIfA24bYNVeJgyXofrBIhIKbCbU4P/ziELwt6zxzdCCkFRtUhk7r7aG9gUgkuWRjFgqAEBSCtgHyneb3wq7GDFaoa+d1BkVNpcGztpYOLlvKDeziFoiahBYEPLXOY3UeiH4YN5k5weX/S+m1ZPc+OjtJa7Sd0//D+POb4BgBR9FZJVvaad9GalGoohw/bwd25lhyctSeDeSTGFfA1swmZDM6l7O3LpMGQqTJCDhXwuEs/ShhtZmSShykViBV/FXnlB4nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H+yRrEBiSV4pHQS17Lc1CDI4bwaXkCEmgGWhT51uVrw=;
 b=HWTinL2gl6qXiOrSueRw1yds9mR0DEzi8JdFlVngGEaOOBAhPQRcSFXBawSdIb3sxoGBi4vtyn8xHmD9qQcXnAiQY22IuOqiTqDZVNuRIKfWIROx3d6TLzkbNdpiZfMukw8Qacdh3FJ8jr53lzUcvfyJ4UmyLlYbkxFkSOAhHIUj6BPSkuoEjWufpjlXmVH0DLGArbmkevOYBS80o/0SHy5gH/QRbgjwe/ON9slIun2hJVGEKUTBT35Er6jFnvtRiyz5jWLMVactyVAFACp0U+bhPkM82T67EXs5HcpCHctBi+tw+8Oz+/QChriWhAk25LUYFMOUrZbKBJpfCTE96A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H+yRrEBiSV4pHQS17Lc1CDI4bwaXkCEmgGWhT51uVrw=;
 b=Mj5tvMQM3be0npq2CHf0tR6TauFep9/7Aux9ynnhOK95Pr9TuSJVIEG9t5gEVjtK2yXDN0IDOloYHO0X6LaamX+N9uzFTkdS0hvI4T+YPV+SOfWaazt/+CPFz3BI/aD9F3qHrfi56CS9G7+j7eHj+Wme86fbajX7z/oOT14DjomJsUte8wTuNtBMi1xuio0a4i/tzjh8h0H5xrEfBA8l18lpIB5nRL1NjED5Am0HwyEoSokw3q3C6rF+hwdS8M5lTK7ykeFyKegwtfe8sMmq7dT/iXJ9O76fwB39gPwQ/J2x2+GmecQZN5+xusLwjogVnpp9ZuF5LlTHV4CATs7j7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CYXPR12MB9441.namprd12.prod.outlook.com (2603:10b6:930:dc::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:01:12 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 16:01:11 +0000
From: Zi Yan <ziy@nvidia.com>
To: Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>, tarunsahu@google.com, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
 Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
 "Liam R. Howlett" <liam@infradead.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Kairui Song <kasong@tencent.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
Date: Thu, 10 Dec 2026 11:01:09 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <503BECAC-D6C1-4754-B7E4-069245DB153C@nvidia.com>
In-Reply-To: <axrLO5LMv8ayfgR5@kernel.org>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <axG0Aq0mUmK82OuC@tiehlicka> <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
 <axq9PthA3hlN6G3V@tiehlicka> <axrLO5LMv8ayfgR5@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0127.namprd03.prod.outlook.com
 (2603:10b6:408:fe::12) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CYXPR12MB9441:EE_
X-MS-Office365-Filtering-Correlation-Id: fb23b234-62b9-4241-39c8-08df56d6cf81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261021121427099003|3023799007|22082099003|56012099006|261102123227099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: HIdo7iVXUk4o7lkRiPab7OKm30bfdhyumKp/Jcf3w2e+NEkftOOAUlwQIiv4tXzlCdDQatsbnqSmbyYj0Ts16U/4YapiPHL6qIHm2jt+HectaFTmWrFyZGYJLBui1mgn3B06tqTgtWsZe2eZLnymQZOXaFgQnE8jDtuPl5nylOfzeUJThDjcpZmcVqaH/4edZ1KIf7ayxP00cTvKs7NXHeNlLVRm86X/SpIVVeiwpWnmr4M9kF/vhQ9eZ7qArbtZr5BVws3nyBUyWVZIYZoOxYoqEEP2TWvUagYaw4yyfzDyR+NMWHsc+E3WKwA/ZSzgIlJ4W28Sil+xkcrnOugKf6Fzll3ryAtoq/xDq8fwdoD3eWp2iWXgHjPGr9+S7THR84Y3UzDB3F9FGM771sNaMY0FGQyabk5FRJmj7MVgW6NGmLB6opTfJauwseVY+qjGF1t3enUWghg9hOm6OIIYeBYxsFH8p+gNsPvCOlcNx/w6S2mOXKCfAQN67ZlkULOGi30WhBcXTe2gB9Rt8Wa2zCtzK2p5J0elOig59xIV1AXrrAeo/Kh0tvfvLgWm4m2Ny8Nt2RJTUqD0j5vvqaSUpuYDVl57yFo7chsKWiwF1UnJtZHloTQoMzjWDLzC5ZMF0IafB0D/Z3VbOK/xBjI2JVXCb4C6O5UhjrdvoFdl8Os=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261021121427099003)(3023799007)(22082099003)(56012099006)(261102123227099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jOiXKj4Z1pYJuXj/cvmpujhM9XmoGqkURUkaM5nQ+ZzbJxE3Px/uLkh46JLj?=
 =?us-ascii?Q?acCG7/ktXgMfItpE7qJgxDmwIYGgQOmQ2I7UI9E5uUKJj0F8tFjXo4Pw6jcQ?=
 =?us-ascii?Q?3fRDrf/LP5bRPsnDFNXiHQILe29WyXhlGZ49x+XNX2TZuUBCx+D8hwUJgbfK?=
 =?us-ascii?Q?p2yLFMjEXJ9o1ToQBmpVshtV5Vnd6EXeNOsbPaudFm26iFgGI0VzdtLnMMLv?=
 =?us-ascii?Q?KcQSJAX5EPdRvfk3+GK5o8Hp0ncAgTwlAFB6g5ql54PV7Vy9MHj3lUYPvZnV?=
 =?us-ascii?Q?sBTpd65YfZr5ku4jNEoH10+prEpKaHt0+34UYqBpXdOfsMAx+eC3Ug6S6FCm?=
 =?us-ascii?Q?qjWi5egQ1CHvhqEd3au4cd58LP5xZExH9+1RU3wQFHBdVR1ZY5Rj30rQrxdM?=
 =?us-ascii?Q?85Bc1Dr0vlCtkqu/ItPS6H50ru7MY4GxTj6IQ/RXy5HC2TLvvoB/0npm61Wq?=
 =?us-ascii?Q?SYMa0hhPkqzx5oaprqfILhkrh7Ganpj+a9bSgBvCxUuc8neNySeCLu3zBtEo?=
 =?us-ascii?Q?BYIVqwP+KtU5Sr+rsrnNA/RUlKBQihLr7yjEXqeAlpV0sIi52MiGMnQFYx77?=
 =?us-ascii?Q?o9aYGEyit7h4SdYwUWmrJKRmWShoJRl7iQJg0zLQLz5qp/lPTplZdmTE4R2m?=
 =?us-ascii?Q?40oCsoYK7fmRHwDMpnlFvZJsSeSjpWYOWwwGl2snoEHJWC0IhqqT9Fgv0hES?=
 =?us-ascii?Q?5Z6g/12FZROLnFafdFGJNkcToN0aNcwmlehakmlgck0pKVWnHTraqY5xPZyg?=
 =?us-ascii?Q?mmu2MN1Sse6N/xyTnd0nv/aVM6xuS2hv5Ef0EHIHKjHbbJjGnsd+WiWAp1OL?=
 =?us-ascii?Q?ZaSw/F/JG2MV9Y2aEbEtVKfPfXJS1ohxKRYhB37J5jl42Ogg/WJwKJwfHgJS?=
 =?us-ascii?Q?Z0Q4Lvc6qGbw1f1Zey+IJ8wbZ9y5z1Z4EKR+L+SnQSd+Cr2cwZ1uyYRykEwB?=
 =?us-ascii?Q?hxA45pK5AJRF2AjUOBnKzAoo4zv4bh/s1GZybbhlHzxWz5L3GYAm26XeFlMS?=
 =?us-ascii?Q?hxBDHuEZqmAxXqqW4zGT/EjQiBPzji01azSDKCbsEqbYpMdyknchqHxcj3SB?=
 =?us-ascii?Q?j+OgFFcUWyjZpVW0qGPvSHuqvxAH91NnmtK9JAIH8Cva5A2kC4LeiYDVEI1b?=
 =?us-ascii?Q?SrA2IqMNw97KZxAHkUy/WYzqTmoiMcV5AJ4KzPVSV0/zo1GH8a0/vBexO+pQ?=
 =?us-ascii?Q?xWVvEDxu1tuKbBkOI/73wqPbiKKMJQsn2lbZYh7TozILTF7rrnZ3V/n0LmNF?=
 =?us-ascii?Q?B3dBXE7aL7R6pnZeGXEKxi9njJez6f/L1jCKy+B0GFNl8PyXkoFEiHp08yW1?=
 =?us-ascii?Q?GTNJnKarthYp2VWddqFaZm6AeYOBQrcamXX/bk9FCbmcAu+oqodZe5aMJDEt?=
 =?us-ascii?Q?0XiVN98OLSF4NZtS++YX09dWyL62NnQMwhx0SZV0OVJ3ha8iw11tv617AMkL?=
 =?us-ascii?Q?YFR1c4gXaA6EYnhUr93JRgOUzUXews1aNX+V8wN4/iXmjD6q6XxDV+ExIcdG?=
 =?us-ascii?Q?H4blFlUuyy8N8XGUGqeHgYisjFXr9+k/J3hPM1NwBWbLOW7bMHW7noe5eMRD?=
 =?us-ascii?Q?GQ0DluYWip5W8b88ZZkLTM5l4dJ/M/zNUT+KrGBsjcvidCY9tQOnebBz5RCN?=
 =?us-ascii?Q?Q+TUUzvce5fa3cwZICdtkepGZrRj3hjVF75c/uD6kkzjFZ5OGdBJGYhbeboO?=
 =?us-ascii?Q?Co8p75eUVlxk9bsiFu/18k5WCfPMKJbr5jCLFqkDSjWF7nrN?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb23b234-62b9-4241-39c8-08df56d6cf81
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:01:11.5577
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hNdOOcOynyfSmIBbkMNlz0fUaN8mdprcTUcp41SoizXIaUz/t7cK57eVscXqCHTK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9441
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_080125_288118_1D76933A 
X-CRM114-Status: GOOD (  19.36  )
X-Spam-Score: -2.9 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10 Dec 2026, at 10:54, Mike Rapoport wrote:

> On Thu, Dec 10, 2026 at 03:54:54PM +0100, Michal Hocko wrote:
>> On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
>>> Michal Hocko <mhocko@suse.com> writes:
>>>
>>> Hi Michal,
>>>
>>> I have tried responding to your both comments in one big comment below.
>>> Please take a look.
>>>
>>>> Sorry for cutting your message somehow aggressively but I suspect that
>>>> with the current CMA semantics there is not really much you can do about
>>>> your problem. You have reservations and expect you size them to your
>>>> known users. From that POV you are effectively creating a restricted
>>>> resource (similar to 32b low/high mem situation). You can (ab)use CMA
>>>> ranges for movable allocations as an optimization but at the end of the
>>>> day those need to be migrateable away to preserve the original intention
>>>> for the CMA.
>>>>
>>>> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
>>>>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>>>>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>>>>>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>>>>>    swap-out makes progress), the zone is declared all_unreclaimable and
>>>>>    the OOM killer fires despite large free_cma.
>>>>
>>>> So what happens when you have your real CMA user to request the reserved
>>>> CMA and it is occupied by movable allocation that simply cannot be moved
>>>> because there is no target to move it.
>>>>
>>>> In other words isn't this just moving the problem around?
>>>
>>> Not necessarily.
>>>
>>> Ther is a CMA user that does not need CMA till the end of kernel
>>> life. They use it only just before kernel performs kexec. This is KHO.
>>> and KHO reserve CMA at the beginning of the boot and this CMA memory
>>> remains till the end of the kernel life.
>>
>> OK, this is similar to crashdump kernel cma reservation.
>>
>>> CMA area currently anyway are used for movable pages. It is just
>>> allocated based on some conditional rules. What I am proposing is to
>>> conditionally enable (which will also be configurable) [0] the migration of
>>> movable pages to CMA area. This will utilize the memory properly and
>>> avoid unnecessary OOM caused by non-movable pages when certain CMA area
>>> never going to be used till the end of the kernel lifetime.
>>
>> So essentially you would like to consider (some) CMAs as a memory tier
>> and allow demotion to them, right?
>>
>> Whether that is a viable plan I cannot tell. It seems that kho and kdump
>> are mostly piggy backing on CMA just because it is an existing mechanims
>> to have a reusable memory with some constrains.
>
> Well, yeah :)
>
> In older kernels kdump just reserved a chunk of memory at boot and that was
> completely unusable in runtime.
>
> With CMA, the memory that kdump/kho will use during kexec has usage
> constraints but it's still available during runtime.

Time to consider guaranteed CMA[1] again?

[1] https://lwn.net/Articles/1016844/

>
>> Anyway I would look into
>> how/whether memory tiering approach could be leveraged for this purpose
>> first rather than inventing a copletely new approach.
>> -- 
>> Michal Hocko
>> SUSE Labs
>
> -- 
> Sincerely yours,
> Mike.


Best Regards,
Yan, Zi

