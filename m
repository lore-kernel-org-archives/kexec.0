Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E996606A321
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 11:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZVjD4Da0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G3GulIwO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=; b=ZVjD4Da0H+pmpwWw3fcK9e3RwD
	kPWYR7KCd1dDR15SNL4HZErP9SpjZo7ogUxHMy3llJ+Pq5XhrSANTt7znEWgtk5Ot5IL2OjGBhkP4
	lLq6cQx6M2D5CXkt6LUWftf6BqSGO8HRvUXkwZF4al+rLbVY4vJ7gHST7e/l/P2imGr40UYoi50dF
	V1/vSSWA3mtpz8Vf1RXgQQTOhX/p9hI2st6SHMH32UmdnVJ+n+HMXLyDafUXJ/JZdn5wixa4YcHqo
	elQLZg2QZb3p0VLAgl1IwnSsFSRL6T544lFEMcb6eb0ztkcHcGex78scWn0ipyAtpTMe2u3HxEAS5
	58D4lvyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQr6-0000000AL4L-2010;
	Tue, 15 Dec 2026 11:38:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQr4-0000000AL3j-0u6M
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 11:38:03 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA7JXY4029741
	for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 11:38:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=eBwPQZLu8l89bV3UpUXexx
	mh/fbam1cDZ73c7IzkJ5M=; b=LoeHuEOkPMgoePs1KZ90kHMtSaIvcLy6eeNip5
	I7ts7B29iMF3EUwPbX7t1QaPMbewPVS7WEf6Edimv3/KW7XyXujYPWzjfmLR4ran
	NJJuTfmP++q854tTzSLDYZqUbAcQtsX1kj/N2dcPc72TqLSAxay7ldZ+JvfL9FUC
	ji9W3xyGnkDoC1O1ujzco3vX9tyE6KS3Z9PhOwCvPPAQeT08kmpnUSv69xWRGm7w
	w4pmg0XN66tiYyxH3Ofn8+aNK7F/D14LxV6FS9N40T7ZVcCNgYZP/F8E9HS63fb3
	IxOR8fT+XdbmEyniH13hZ42RPpxuNrSXlVEq0H1e9n+ZUMJw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09jfn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 11:38:01 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso1947677eec.1
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334681; x=1797939481; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=G3GulIwOqkkF2C8p49B81oSSD0ajJjV0Bzdu1pYK9J23nqzMD4oS5tgjypwqiA/pPz
         Q1Rpwt5lYSarvQ//iyIryzat2kNFBf8Rpstaonhl1Zqt4hgKToFqhjGc2xuTrR9pXRSi
         4XQfXuI/6aHKLGnS2oeSX589fnlvzchfaI4pXyyLqgNfhbG49L0r9qe/yp+ZIDxnd/ZG
         f/BE+M1xGmrEMlQrAjSIG5l5yq5ulxWDKeG4heFU2N0g7e7NFkOay7FOGqssXhD13Lsv
         4HcnhSuxjYnrO6M2FLw71KdRwu/TCRUc0vEK486eRxOqGxIpHKuF8sW+1MHIg5axpcuU
         dkXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334681; x=1797939481;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=MqEHBV+gtCGuWhpAZwotCU67OPtFyTAf7W+ZzaNbZHU6dpKcwvbKoYRwn5G8ZAzUiR
         sBwxycvC1sDN3jYfttrrABJ5pdQlq1fyTEYEzCGlIIy5JbLHpg0MTyfq8BHx9gQO9RZ7
         dvbjvzxXI9Nh59Dfl/SfqjdxWKjvgRtXzJ+P3OODmd5ax1vYwQf/QLrS7yxowdp1hJjX
         cCZ4lTzvAsFxC7eK/WxcHLyCMDUDqK62JFQSzgpAvFglc4gVQ39vv/VlX5gJNxpfu1T4
         XWDlHybyac/H9xyPDtvCfv8vJfbTXY7GoHaJZ8t7FiaQ8dkDziDUF1kC5OUpkxxQclQu
         kcaA==
X-Forwarded-Encrypted: i=1; AL+hErGZKqo7y3tv8Jnt2BmNYF7xPIrAODpZQi4lKG4fgWI0mTfWrBlDuww58lrAxa4oXZgpiFkL1Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uHkjpS9OME8WEK1Eh7spZXZxCJl3+TpjDzEVmBOFDQWpkM/H6h4
	ORyQaGo2PyYpI44Ml/PxMdTbjOk0orzHcgMcIABxblaDRHfMGWfMJ+ndzHnXZfgQSeSTgVv9UXQ
	tblX9gKjZ8x3ZEpShhbgrcyEbKItO5BLyN3msSy6fLlXangUXl38eKZ9y7okoKGE=
X-Gm-Gg: AZFdTZd1i6ByAWmpDeZ2VBufYv1ZIoZghWfitTUykNCpajhn7MBqZzSiH0aVQwD82ML
	FaoLP7/oc8swkZVX5IiIReWyDZpxxAB4M3i6SRNxEWtPec8C4ppAGXsk25kKW6GWWxfv+4fuWb+
	6Cy9od33aymcO4l2FNsx2/ozUz1fXn2ZxQzYwCl9ArAsWXRxsstJNow/ENFnf5nL0xA+7cMyVPE
	EhEgW90xw3fmJ7DkCkF0cKOvt4cInTo1qsdqbo3SD0gvp4gdC4Y8EYxxreq7HTiryjEXKnc98gh
	FxdFUFEYFeW7QDH3u7Cb3akBHO0+9wunE4aDl4qjEaamgYpog9NP/t3d+0YjaI5HYogUshDv2Jw
	i9Lsu25pGAq8avS1XnR9PuZRxijORfPQOXCZxrIxZZ+SPNsrOuf77EY6uire9XT6I+ZVMBBTY6m
	1QJFNuIiW7EPduWdaV5CO8wNMl3Ir9Bw==
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11747046eec.5.1797334680559;
        Tue, 15 Dec 2026 03:38:00 -0800 (PST)
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11746932eec.5.1797334679858;
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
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
Subject: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within a node
Date: Tue, 15 Dec 2026 03:37:55 -0800
Message-Id: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: z7sUm5p-Q702LkiUASe8_W4Z-WCgxyq5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX96lpzLnR/2sr
 uaQIyXQniE2lCL7hZw6jUHMN0fz1Dii4pQz+iFaEHuLzRqFcpEI1IaiB9t97grylgu4INeSimRR
 7TZhJu1omkLdqAaiaIURe+BYdSyVrmhe7CeMNqhbOIceWIRzdY3K0XIn5EnOFuvsnnjqmEXOO2C
 J3i5Lk+fpT1yfEgX1eNkuesR2mdTbqdE8i7W2ZEBBwCSIMhrHo16mTWzxAaSwAyaY5BoyJjvVp2
 0/hPNpcdIjGT6HHZTgDVPYfrrhHnNgkAXUf5mgtSNEDmSt2cdf3SdlU3In0QjIknVUZQeu9agU/
 ZYCd9F24OmW3ug0h/mryuV5U1s787wjZM5uE0pfWPIhvWsPdR65LkJUpTqy5XAgj/M23TuLII/m
 OuN45BllNqfySLhSrB2yWfChAkB4JA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b212699 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7c2DSRdwlPQIyOYFp0kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: z7sUm5p-Q702LkiUASe8_W4Z-WCgxyq5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX6q1AgpJTt8fO
 QK0kY5Qy/GwS8hHDTeGgApmWx97K2s91xDYy/z1sf2THYsSMHoluuOCEUyOYtV8+9k37oWjJfRU
 Ji1D+XDSdZ1gbh9/sYAXmqtbQPF4sBg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_033802_259288_33391CF4 
X-CRM114-Status: GOOD (  18.76  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
specific zone of a node, so that occupancy can be rebalanced between
sibling zones of the same node under a user-defined policy.


Motivation

On single-memory-node systems that use ZONE_MOVABLE for power management
(e.g. phones and other embedded devices that offline and online memory
blocks to save power), a hotremove+hotadd cycle leaves the zones of the
node badly balanced. Offlining migrates the movable pages down into
ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
movable zone comes back almost empty while ZONE_NORMAL stays full of the
displaced anonymous pages. Allocation requests that must come from
ZONE_NORMAL then run into reclaim even though there is plenty of free
memory one zone over.

Nothing corrects this automatically - the page allocator fills zones in a
fixed order and kcompactd only compacts within a zone, never across zones.

This RFC adds a generic "migrate into zone X" capability driven by DAMON
policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
capability as the existing node-to-node mechanism cannot express an
intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
of the same node).

Patch 1 adds migration_target_control::zone_idx, a ceiling on the
destination zone of a migration. alloc_migration_target() reselects the
gfp zone bits so gfp_zone() yields the requested zone; the allocator 
still falls back to lower zones if the ceiling zone is full.

Patch 2 adds a per-scheme target_zone for the migrate actions, plumbed
down to zone_idx. With it set, the operations layer no longer treats
same-node migration as a no-op: a folio is skipped only when it is
already on the target node AND in the target zone, and migrated
otherwise. This makes intra-node zone balancing an ordinary DAMOS scheme
(e.g. a paddr scheme over ZONE_NORMAL, action migrate_cold,
target_zone = ZONE_MOVABLE). Exposed via sysfs next to target_nid;
defaults to DAMOS_NO_TARGET_ZONE (-1).

TODO:
- Document target_zone (ABI + admin-guide), add sysfs selftest
- The vaddr path not wired yet — only paddr migrate supports target_zone;
  vaddr weighted multi-dest path stays node-only
- Figure out if "ceiling" the right exposed semantic, or should it be an
  exact target that fails rather than falls back
- Check if a NUMA_NO_NODE target_nid combined with a zone target (migrate
  within each page's own node to a given zone) is worth supporting
- NUMA_NO_NODE + zone target (migrate within each page's own node to a
  zone) is not supported yet
- hugetlb - the patch1 zone constraint doesn't apply to the hugetlb
  allocation branch, which is fine for the anon use case for now

Georgi Djakov (2):
  mm/migrate: allow migration target allocation to be capped at a zone
  mm/damon: support migrating to a specific zone with migrate_{hot,cold}

 include/linux/damon.h    | 11 +++++++++++
 mm/damon/core.c          |  2 ++
 mm/damon/ops-common.c    | 23 ++++++++++++++++-------
 mm/damon/ops-common.h    |  3 ++-
 mm/damon/paddr.c         | 14 +++++++++++---
 mm/damon/sysfs-schemes.c | 28 ++++++++++++++++++++++++++++
 mm/damon/vaddr.c         |  3 ++-
 mm/gup.c                 |  1 +
 mm/internal.h            |  3 +++
 mm/memfd_luo.c           |  1 +
 mm/memory-failure.c      |  1 +
 mm/memory_hotplug.c      |  1 +
 mm/mempolicy.c           |  1 +
 mm/migrate.c             | 33 ++++++++++++++++++++++++++++++---
 mm/page_alloc.c          |  1 +
 mm/vmscan.c              |  1 +
 16 files changed, 112 insertions(+), 15 deletions(-)


