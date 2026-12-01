Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F622606A337
	for <kexec@archiver.kernel.org>; Tue,  1 Dec 2026 09:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VnxbKOLx;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kmA453++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QiKUJT9urCn2hrJs/ic+w/aVSyG+x4K4O6jULtL1sdQ=; b=VnxbKOLx1xEf1Ln36DIfYNEDc5
	0aeJGOqf09cBvR2IbZ8sqYmGe41foH9KeWHy+rBClYz0AHQKfpKAbGHbC8esD4/YCB90Y1Fs1WZuJ
	UQO0fo06/6PFC5BQPh1kCcrBYBIdpeYunBoogPArv9S1j5oCQzXuJOQs3SViqDQDkxqVv+OJRT+gU
	JZf3a5m3QCuh+h4AzDwZSwCz62BrKPT66qDo1BV0/ju6+bBHg/rQXmDonWSb6oU60qajS+Z1jLOdW
	4gglOQJuxlXV94JQrnhen3QpMywORPMIdJvbl4ihsmzLSrzcQfq7FXTMxMNMmP/7fd64HqrcE1U6E
	3NZyEwhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKUs-00000007GE0-3wwI;
	Tue, 01 Dec 2026 09:50:02 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKUn-00000007GCU-2eNI
	for kexec@lists.infradead.org;
	Tue, 01 Dec 2026 09:49:59 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Z1nr3573111
	for <kexec@lists.infradead.org>; Tue, 1 Dec 2026 09:49:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=QiKUJT9urCn2hrJs/ic+w/aVSyG+x4K4O6jULtL1s
	dQ=; b=kmA453++NVtZN3olzei27OY4YP5KloGQqvd6ele7mbgE3yxGldiyqTQZl
	AQxRWIZN06EHDLrKywLPkile5ojovjhDWBoBGFH2zblQUdtqKHSl4eu9wQFp0WDL
	oSAmBayPmwwJDwrA0Z6niNwQMyKssufnqNMPeYGNzX+9H3bxIgf2RPTwkkwLcz9n
	KppIHmzoeH2jINNDNlWQC/Xipgyq+/daNXaCj4s579RxMxptdJ6mtAApLk5iKkRL
	ogLnX1SwPzLXt6T1IrIZSDtShwf/IfWlvc8afUYIWJSzYRNTgN+ZGRiCJssbEHmY
	sq3yBxkDE8Bp5+ryTaXva+6yaO2NA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchkk13-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 09:49:54 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17cd56939109
	for <kexec@lists.infradead.org>; Tue, 1 Dec 2026 09:49:53 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byy0cus-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 09:49:53 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B19nn2f49152324
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 09:49:49 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 70EA22004E;
	Tue,  1 Dec 2026 09:49:49 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3967A20040;
	Tue,  1 Dec 2026 09:49:48 +0000 (GMT)
Received: from li-4c4c4544-0042-3610-8056-b8c04f473234.bl1-in.ibm.com (unknown [9.123.6.60])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 09:49:48 +0000 (GMT)
From: Jyoti Gupta <jyoti@linux.ibm.com>
To: kexec@lists.infradead.org
Cc: Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH v4] ppc64: fix vtop translation when a page table spans multiple pages
Date: Tue,  1 Dec 2026 15:19:41 +0530
Message-ID: <20261201094941.388732-1-jyoti@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6IzfkEsbQ9t4
 hX8nWvmkLKb2ly/c80poXZcmrzyW2Xc51synlGIJNA0T17FVNm73OrHGv23cI6hFKnDgC+5C2bY
 sv4JJf/gSXV8uh2i81DQd21FWFC+KYKAnN0y7xbMLrX2wzvk9HBJU19rDHRatgUMbBFbyxzCmvQ
 x5xjFQnhjGYSepM1W8oSbNC2L3/6UVQIVaLsHfovUiMnBPO5b+jW4vHNy0uUj1T2htWLFZEvcux
 4xvdxJRD2IDo7J/I5IpfDMpksql9b1LDNURJlkTyapI9rrLxEhPZIVqr6vIxOr5y+74/Vn/miMu
 g9i0zzkMgiIytjVcWsnIRdvM28krdQ3t+rCqJtNkzIz4ndDcx1lx53Zh9+PJzMsQLMLwzcjlegM
 MJnlHETk7cgJZye8XCyIQOiNkZlFc6d2sCFPJblEaz9Pv2zGv7ouS22WlI7AUZuHv/TUZatU6AM
 rtRiyQraIGvLzXpF7eg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0e9842 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=z1aVBKstAZMI3IGxrc4A:9
X-Proofpoint-ORIG-GUID: PZJ1EwG3kf0KWK76c078dRANYv19AX6U
X-Proofpoint-GUID: PZJ1EwG3kf0KWK76c078dRANYv19AX6U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX2a0L8P1Tcx6s
 mGwOWH6eCEq8C9JqRdUnbYShVQO4SpVne8DbOs+4VVtkjdRp8M9yM10C2YvT7OjCS7ulElxPb1b
 IX05wmZZh2j7aRTpMW2njzOZfLS1w2U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014958_397414_2B4D1006 
X-CRM114-Status: GOOD (  23.51  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ppc64_vtop_level4() reads the page containing the start of each page
table (PGD/PUD/PMD/PTE) into info->page_buf and then indexes into it
using PAGEOFFSET() of the entry address. This is only correct when the
whole table fits within a single page. For a larger table, an entry
beyond the first page is read from the wrong place, giving a bad
translation.

This happens at the PGD level on ppc64 with the Radix MMU and 4K pages,
where the PGD has 8192 entries * 8 bytes = 64KB (16 pages). For the
vmemmap address 0xc00c000018000000:

  PGD index    = (vaddr >> 39) & 0x1fff = 6144
  Entry offset = 6144 * 8 = 49152 (13th 4KB page of the PGD)

makedumpfile reads only the first 4KB page, which holds entries 0-511,
and indexes it with PAGEOFFSET() = 0, so it picks up entry 0 instead of
entry 6144. With 64K pages the PGD is exactly one page, so the bug is
not seen, though it could be if the kernel increases the number of PGD
entries.

Fix this by reading the page that actually contains the entry being
looked up, rather than the page at the start of the table.

With the current index sizes the PUD, PMD and PTE tables always fit in
one page, so the problem cannot be triggered at those levels. They are
changed as well to keep all levels consistent and robust against future
changes in table sizes or page-size configurations; there is no change
in behavior at those levels today.

Before the fix (Radix MMU, 4K pages):

  # ./makedumpfile -c -d 31 /proc/vmcore /tmp/vmcore
  The kernel version is not supported.
  The makedumpfile operation may be incomplete.
  Checking for memory holes                         : [100.0 %] |
  WARNING: Invalid free page order: pfn=234383, order=2305843009213693953, max order=12
  WARNING: Invalid free page order: pfn=3c0c5b, order=3319433498405634048, max order=12
  WARNING: Invalid free page order: pfn=5b0950, order=3319433532765372416, max order=12
  readpage_elf: Attempt to read non-existent page at 0x18000000.
  readmem: type_addr: 0, addr:c00c000018000000, size:32768
  __exclude_unnecessary_pages: Can't read the buffer of struct page.
  create_2nd_bitmap: Can't exclude unnecessary pages.

  makedumpfile Failed.

After the fix:

  # ./makedumpfile -c -d 31 /proc/vmcore /tmp/vmcore
  The kernel version is not supported.
  The makedumpfile operation may be incomplete.
  Copying data : [100.0 %] / eta: 0s

  The dumpfile is saved to /tmp/vmcore.

  makedumpfile Completed.

Reported-by: Venkat Rao Bagalkote <venkat88@linux.ibm.com>
Closes: https://lore.kernel.org/all/c6b26023-c629-4f09-a449-dffeaba06082@linux.ibm.com/
Suggested-by: Sourabh Jain <sourabhjain@linux.ibm.com>
Signed-off-by: Jyoti Gupta <jyoti@linux.ibm.com>
---
Changelog:
v3->v4:
 - Update Closes: tag to point to the lore.kernel.org thread.

v2->v3:
 - Add before/after makedumpfile output (Radix MMU, 4K pages).
 - Add Suggested-by tag.

v1->v2:
 - Expand the commit message: explain the Radix MMU 4K-page PGD case
  with the vmemmap address example.
 - Explain that PUD/PMD/PTE are changed only for consistency, with no
  behavior change today.
 - Add Reported-by: and Closes: tags.

Testing:
 -Tested on both 4K and 64K page size configurations.
---
 arch/ppc64.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/ppc64.c b/arch/ppc64.c
index 8ad9d6e..53b0004 100644
--- a/arch/ppc64.c
+++ b/arch/ppc64.c
@@ -397,8 +397,8 @@ ppc64_vtop_level4(unsigned long vaddr)
 
 	level4 = (ulong *)info->kernel_pgd;
 	pgdir = (ulong *)((ulong *)level4 + PGD_OFFSET_L4(vaddr));
-	if (!readmem(VADDR, PAGEBASE(level4), info->page_buf, PAGESIZE())) {
-		ERRMSG("Can't read PGD page: 0x%llx\n", PAGEBASE(level4));
+	if (!readmem(VADDR, PAGEBASE(pgdir), info->page_buf, PAGESIZE())) {
+		ERRMSG("Can't read PGD page: 0x%llx\n", PAGEBASE(pgdir));
 		return NOT_PADDR;
 	}
 	pgd_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(pgdir))), swap);
@@ -418,8 +418,8 @@ ppc64_vtop_level4(unsigned long vaddr)
 	if (info->l3_index_size != 0) {
 		pgd_pte = pgd_page_vaddr_l4(pgd_pte);
 		page_upper = (ulong *)((ulong *)pgd_pte + PUD_OFFSET_L4(vaddr));
-		if (!readmem(VADDR, PAGEBASE(pgd_pte), info->page_buf, PAGESIZE())) {
-			ERRMSG("Can't read PUD page: 0x%llx\n", PAGEBASE(pgd_pte));
+		if (!readmem(VADDR, PAGEBASE(page_upper), info->page_buf, PAGESIZE())) {
+			ERRMSG("Can't read PUD page: 0x%llx\n", PAGEBASE(page_upper));
 			return NOT_PADDR;
 		}
 		pud_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_upper))), swap);
@@ -438,8 +438,8 @@ ppc64_vtop_level4(unsigned long vaddr)
 
 	pud_pte = pud_page_vaddr_l4(pud_pte);
 	page_middle = (ulong *)((ulong *)pud_pte + PMD_OFFSET_L4(vaddr));
-	if (!readmem(VADDR, PAGEBASE(pud_pte), info->page_buf, PAGESIZE())) {
-		ERRMSG("Can't read PMD page: 0x%llx\n", PAGEBASE(pud_pte));
+	if (!readmem(VADDR, PAGEBASE(page_middle), info->page_buf, PAGESIZE())) {
+		ERRMSG("Can't read PMD page: 0x%llx\n", PAGEBASE(page_middle));
 		return NOT_PADDR;
 	}
 	pmd_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_middle))), swap);
@@ -456,8 +456,8 @@ ppc64_vtop_level4(unsigned long vaddr)
 	pmd_pte = pmd_page_vaddr_l4(pmd_pte);
 	page_table = (ulong *)(pmd_pte)
 			+ (BTOP(vaddr) & (info->ptrs_per_l1 - 1));
-	if (!readmem(VADDR, PAGEBASE(pmd_pte), info->page_buf, PAGESIZE())) {
-		ERRMSG("Can't read page table: 0x%llx\n", PAGEBASE(pmd_pte));
+	if (!readmem(VADDR, PAGEBASE(page_table), info->page_buf, PAGESIZE())) {
+		ERRMSG("Can't read page table: 0x%llx\n", PAGEBASE(page_table));
 		return NOT_PADDR;
 	}
 	pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_table))), swap);
-- 
2.55.0


