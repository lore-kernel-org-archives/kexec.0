Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE4F606A32F
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 11:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mZ32+dfn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyMcx/Aj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQUP6J0E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=; b=mZ32+dfn74CDP9
	E5UL5aZNDc5eGNqrDjiE6sBcw9mTOGhDgeH17P4iGX9wx0CUsA3lqacgHk/g/oKjdOud+ls0HvbJY
	qfhsogLCr+RtEGCj1BdGcjTIA+W/8xuVCybZ3b/LZ3d58Ce/i5nb++yX0AQ9ULXzsb5w3ls8Pmt84
	Y2vcrtFO7rmIDo0Tsi5gooPLNi02+9QJcflAGqntcLSiUIp0n1HKpEEwYQ6AlNDUryrlbxm90wewe
	Ktbaz5DTVHdvLPJrS1hVTjRE15DlItP2tMXFeKMfxbLE0wEchhxhpw7dq9zrUEq6kuyKU2PDv+QcQ
	qFH1oCeqI6dLOWWcl7IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQr8-0000000AL4k-2MiF;
	Tue, 15 Dec 2026 11:38:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQr6-0000000AL47-1bGY
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 11:38:05 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA2bJB1465256
	for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 11:38:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=++VCXdWFxoB
	Ap9f3hekT58Pn9Okw+y5o+UyGVwtKxss=; b=KyMcx/AjB96GLQ2gavaeeaRYetR
	l01w7Kc48NPNJIyL6xl3TYNxDcTrxZl6GDxVtY5Z5knsCA0K2R0Zv1iDt5kq6AGI
	rVZSo0PnOxuleFdvMILmPbOio/p4qt1mFDAsPxK4sQzBTzbVwiMOsMV2gxXGCA4E
	oIQ9iNjuXxeQYlUtr0ozhpsN1svWvhgCIMHQ4GEyCFty480dZ1qKnpIrmHsLJEi/
	4qmTgXWnQ5sP65CPxfk9WMr/77RXllozDhxXOCU/psT8p+aij+iSo8H+xf19w2QC
	SaOLXN4WlgQvVBsXWB+/fwbnwyQZRYUcC9emgivFZ2wg8NlDF0DhChxBURQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41nxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 11:38:03 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso915581eec.1
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 03:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334683; x=1797939483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
        b=QQUP6J0Ep5IdN1icDblAK3R32K8InA+QyIBo5dURaRbk8d1s+RWr17vtmhDTBa9V1M
         HfPDOVCiagNMz7frNUaHUbUc89+s/n1zuQOioDM3aejWYbCNI55uInSWOgvJMkxWCDTZ
         q5MJT1gVUxLQxMipP5kdfdJw9l0dM6uWwv7lM56Rz+c46Y+xzWF/b14p4351uGZiTFRo
         Fdw4F2gj96Z1mWCCFV7fLqjBQtxsFcr4Q6rw2Ht43lfkgR+rNrmgItTZJ2seiqX/k5KU
         RH9hFXXg3sxHknaCAaOtP0hS/gjDMvbCiTjXxx8sxe+SBugptyixssAubR1uhzytrt2g
         InOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334683; x=1797939483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
        b=qBrBGP9qNHmizm70ZeAVDqeVgIp+xS/VmaZb9wCjwNCJH5rrfcSZElvfLJC0dnU7RC
         VQI0tXxQSee0E1qWhc+N4z55O8WGn4t1kJU5+tqpwqaij4Ky9RKkI56msy68jZP1xykk
         nKQmRIXrF0H5JOMJefdXIMvBBvaX24+mxYNrfi8fsjQeu2AnXtWafJNnCKsq6wbsXQUy
         huoVXEiW58qfzQlh36LsW75PFTbUYZoTx3VMklJUef0bGQ8hEx9VUc6tuG7WXljkABeb
         GVRfYbVjz4m9xiii+Qodh9UdXJMW5tqm34vfNBgdEmjOAtkKfJZurLAFudmw6kD3jbMX
         5OPg==
X-Forwarded-Encrypted: i=1; AL+hErGN/2P6aBnjx32+djkkDCB4nISw90iom9nCwmJf2Wkt6LRpg3KIQmIq1XB028RvySQHBZ+7yw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHsMIBhjpdf4nUtRE5OMMGcr4pvWJrfpsjuNH23HSVQCYrY2vMM
	rk61uFBDzMNb9LC/JPnNoKG04jsmgdR3e4kexwZpbc0qtFgkfSFLWKNV13Zanr4tjHVeoBmLPgT
	yDGb1ZjEEFzpcJwnhgKRCaCItbfeLsCuO2I5GTnhCSyvcpzsPSBlhla9RZGNQef8=
X-Gm-Gg: AZFdTZcKsLxUh0J7W4LS+CNcavME1xq2q1ii8Qp+juUVCMWTP3FmOBKafs24+pUP2Kb
	AkNXsDdw3HnKqbexqRvjajWzGO1jUVQstyDy+Fv+XKqKw+RITloZb6f6uWYyFEYgv44owtan6uR
	zn3XCjh+42K1RZCbInuHLQuBXMx2wvrQVAZ3nWrY/nsKQJyXbpuEJBQJJiB2Tch9Or/Mi+4yBH0
	Kk2HBMsfOcVleW8bQzER7m6XYGFlk9wfaJ0vZ2hLf6PWA/pTiFry5Yg3oTacQ9xUNgc/jH51TGG
	IWvsLyKJ6U0NRMikiuKZnsC1rOVMswTJ/FrkHlPiMuM/FM4YY3lBW+vHMn7kXTudUZEblax8JYe
	2rIkfNXcYcRb8PX1g3tN08ui/8MCBacYX34KPUXjp2OSf95UdO2QCx2ZbMPXKkudYWH8fgdoqib
	xf1rSeTtD0tHshYs4B6rCWXI2fJtsw2g==
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr2598512eec.29.1797334682797;
        Tue, 15 Dec 2026 03:38:02 -0800 (PST)
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr2598407eec.29.1797334682092;
        Tue, 15 Dec 2026 03:38:02 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.38.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:38:01 -0800 (PST)
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
To: sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, georgi.djakov@oss.qualcomm.com,
        djakov@kernel.org
Subject: [RFC PATCH 1/2] mm/migrate: allow migration target allocation to be capped at a zone
Date: Tue, 15 Dec 2026 03:37:56 -0800
Message-Id: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21269b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=vRBaaH-dIJbioxX5n_oA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: q1ioeZ6-rSKce1h2zSdQW6ZOLU3dM5bV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX5BPHgwg7tnBZ
 Jy+o3IMS6xOehU36ucP0Qqd/h/SwC97DpN7TkVk2RYlYS3rkc+DB0AVjEsKDO2U4J/oq95IJ/kB
 seRMC6vNzZO2oBJfwB1/lSEpcrPuVtCPhBCwxBy2dbjUHlPBTMaUmdmDCJoamGyUm3sDBILxtes
 9W/H8rCcnmYzApHXouA+beD+sRLWCTv5y9m9HpTVToaIOjiTwq9ViC6PYjrqoPiOZLt7FCUf6bG
 E/hows1uCvjvpi3tfke9p4yQyFzyUaQ+3b1kBM20lNqvDomEFG3d7a2jAoc0y88UROVBxPCGii7
 lZEfTgpBRaT2AUG2NDA0bJ5ryXh9llbuylvHfLjH3TWkNK5tgC+RekmWbXAplR2vZCOfwfwH78E
 7D95yiXiqAACC8DvxeRs8xXlUR/D/ZqyBuCBgZoYdW94w9OzM8XaA4lKfLH032mYNkhsBNumK7o
 7CU5cxhUguThXCevlSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX8ELLqzMztJEO
 CthXyosQ6e2xke1CnXnJve/t6U5fsuIhB3Xj3qf9z4q/zKaV1lcZ7NVkY/QHJ7QxOlrv76bzkfX
 DsZrqdTvNuiY9rlCn2IkvVQCt6vzL4A=
X-Proofpoint-GUID: q1ioeZ6-rSKce1h2zSdQW6ZOLU3dM5bV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_033804_428051_B463A905 
X-CRM114-Status: GOOD (  22.62  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migration callers can already steer the destination node of a migration
via migration_target_control::nid, but not the destination zone: the zone
is derived solely from the gfp mask, which can only express the coarse
zone classes (DMA/DMA32/NORMAL/HIGHMEM/MOVABLE) and always prefers the
highest eligible zone. There is no way to say "migrate these folios, but
do not place the destinations above zone X of the target node".

This is needed for intra-node zone balancing, where pages must be moved
from an over-occupied zone into a specific sibling zone of the same node.
None of the existing node-granular mechanisms (demotion, DAMON node
migration, NUMA balancing) can express a zone target.

Add a zone_idx field to migration_target_control that specifies the
highest zone the destination folio may be allocated from. In
alloc_migration_target(), when a constraint is set, reselect the gfp zone
bits so that gfp_zone() yields the requested ceiling; the page allocator
then naturally falls back to lower zones if the ceiling zone cannot
satisfy the request. The field is a ceiling, not an exact target: there
is no zone floor in the allocator, so a full ceiling zone falls back
downward rather than failing.

Signed-off-by: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
---
 mm/damon/ops-common.c |  1 +
 mm/gup.c              |  1 +
 mm/internal.h         |  3 +++
 mm/memfd_luo.c        |  1 +
 mm/memory-failure.c   |  1 +
 mm/memory_hotplug.c   |  1 +
 mm/mempolicy.c        |  1 +
 mm/migrate.c          | 33 ++++++++++++++++++++++++++++++---
 mm/page_alloc.c       |  1 +
 mm/vmscan.c           |  1 +
 10 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..2b5026ae38e8 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -429,6 +429,7 @@ static unsigned int __damon_migrate_folio_list(
 		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
 			__GFP_NOMEMALLOC | GFP_NOWAIT | __GFP_THISNODE,
 		.nid = target_nid,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	if (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE)
diff --git a/mm/gup.c b/mm/gup.c
index ace9e6832a39..3dc4bd7d8509 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2482,6 +2482,7 @@ migrate_longterm_unpinnable_folios(struct list_head *movable_folio_list,
 			.nid = NUMA_NO_NODE,
 			.gfp_mask = GFP_USER | __GFP_NOWARN,
 			.reason = MR_LONGTERM_PIN,
+			.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 		};
 
 		if (migrate_pages(movable_folio_list, alloc_migration_target,
diff --git a/mm/internal.h b/mm/internal.h
index 23e4788b22e8..29b1376c5abf 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1266,8 +1266,11 @@ struct migration_target_control {
 	nodemask_t *nmask;
 	gfp_t gfp_mask;
 	enum migrate_reason reason;
+	int zone_idx;
 };
 
+#define MTC_NO_ZONE_CONSTRAINT (-1)
+
 /*
  * mm/filemap.c
  */
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..7e688bb4f260 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -141,6 +141,7 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
 		.gfp_mask = GFP_USER | __GFP_NOWARN,
 		.reason = MR_LONGTERM_PIN,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 	LIST_HEAD(source);
 	bool isolated;
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..0e4fef9fb8ac 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2893,6 +2893,7 @@ static int soft_offline_in_use_page(struct page *page)
 		.nid = NUMA_NO_NODE,
 		.gfp_mask = GFP_USER | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 		.reason = MR_MEMORY_FAILURE,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	folio_lock(folio);
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index d5ed0f1350c3..a6f6c2a532fd 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1916,6 +1916,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			.nmask = &nmask,
 			.gfp_mask = GFP_KERNEL | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 			.reason = MR_MEMORY_HOTPLUG,
+			.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 		};
 		int ret;
 
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a247002148cd..846daf994038 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1373,6 +1373,7 @@ static long migrate_to_node(struct mm_struct *mm, int source, int dest,
 		.nid = dest,
 		.gfp_mask = GFP_HIGHUSER_MOVABLE | __GFP_THISNODE,
 		.reason = MR_SYSCALL,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	nodes_clear(nmask);
diff --git a/mm/migrate.c b/mm/migrate.c
index ba7732389a84..64f515bcc00c 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
 		gfp_mask |= GFP_TRANSHUGE;
 		order = folio_order(src);
 	}
-	zidx = folio_zonenum(src);
-	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
-		gfp_mask |= __GFP_HIGHMEM;
+
+	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
+		/*
+		 * The caller requested a specific destination zone ceiling.
+		 * Reselect the gfp zone bits so that gfp_zone() yields that
+		 * zone; the allocator still falls back to lower zones if the
+		 * ceiling zone is full.
+		 */
+		gfp_mask &= ~GFP_ZONEMASK;
+		if (mtc->zone_idx >= ZONE_MOVABLE)
+			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
+#ifdef CONFIG_HIGHMEM
+		else if (mtc->zone_idx == ZONE_HIGHMEM)
+			gfp_mask |= __GFP_HIGHMEM;
+#endif
+#ifdef CONFIG_ZONE_DMA32
+		else if (mtc->zone_idx == ZONE_DMA32)
+			gfp_mask |= __GFP_DMA32;
+#endif
+#ifdef CONFIG_ZONE_DMA
+		else if (mtc->zone_idx == ZONE_DMA)
+			gfp_mask |= __GFP_DMA;
+#endif
+		/* else: ZONE_NORMAL ceiling, no zone bits needed */
+	} else {
+		zidx = folio_zonenum(src);
+		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
+			gfp_mask |= __GFP_HIGHMEM;
+	}
 
 	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
 }
@@ -2362,6 +2388,7 @@ static int do_move_pages_to_node(struct list_head *pagelist, int node)
 		.nid = node,
 		.gfp_mask = GFP_HIGHUSER_MOVABLE | __GFP_THISNODE,
 		.reason = MR_SYSCALL,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	err = migrate_pages(pagelist, alloc_migration_target, NULL,
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c8478bbd41b7..3637d415ebb8 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7259,6 +7259,7 @@ static int __alloc_contig_migrate_range(struct compact_control *cc,
 		.nid = zone_to_nid(cc->zone),
 		.gfp_mask = cc->gfp_mask,
 		.reason = MR_CONTIG_RANGE,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	lru_cache_disable();
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 173d61dec5cc..e4199510f0e5 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1256,6 +1256,7 @@ static unsigned int demote_folio_list(struct list_head *demote_folios,
 			__GFP_NOMEMALLOC | GFP_NOWAIT,
 		.nmask = &allowed_mask,
 		.reason = MR_DEMOTION,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	if (list_empty(demote_folios))

