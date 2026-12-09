Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830E9606A334
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d26M7eVt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=a8M3GAAB;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rvAIdh40
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TrwjEWJQSq6Wo7afQYeREUtwdbVKVExih6FMrEtkPl4=; b=d26M7eVt7X7r8C
	tNJ25xkPpcL/hp+OYDvUZxrV6er0Qh83Gmjg7nmujhW3U3WYtp64LnGAd0Kf1TGDtMg9iuKN2qJAH
	6o4MykDD6ZT+Blu0xkqlkzsUR9Ol6Rz/suO5H6+S83FZzvrbNSyd8U6Z/VZNV0Lw/X6xEgyhDffVo
	oPMgGPs3Iy3HXk3sM5bVRnkZ5KJibXeYrMDFfFvbkpQcOb2tAwPt3k5dwRImqjek5sBEDn02KsO8M
	/RgyamYSf6LrCB7p+STZ91PLNQxfkDQI8QE+NfyZCDt6SAllbMCXSURuOkmJD1xIrpoNc/T+FKBN6
	nVyq2/Iv8UIzd/EQJNww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE0E-0000000BOPT-0T9D;
	Wed, 09 Dec 2026 09:30:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE0C-0000000BONY-27pi
	for kexec@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:30:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=TrwjEWJQSq6Wo7afQYeREUtwdbVKVExih6FMrEtkPl4=; b=a8M3GAABm+axN6dex5ekxOvQ/k
	cBMDeV4t+mNOntryo/ozYJJbQl3vSUjFQPqM8YnrFaoPsMflNsO0Smh+ShzhVyUwu4U2P1YFtKMMJ
	FTMBfcryV++fIb81YYLECtCoKkkgPdgZJovKeecdFp3MQaWlWDyfdvdYOBOk3gFCQpiZrozfHl0Ea
	2vt9KxHnn4zARAdhC/NUAfZioWlRa8UjRE2p7e1wnilOKzeYQWOUAVlvXRIs3v9VtpPJsJJUOCYV9
	easuq7ngNK3z9Y9flAsr3CQKcuLALl8lvj6Ph0NteuQeztBipWRUx8aTO6vUr0Pu3jwadQpJkbi0U
	ey1rfJZw==;
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE09-00000000YVy-0wJV
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:30:19 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980X7i1905064;
	Wed, 9 Dec 2026 09:30:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=TrwjEWJQSq6Wo7afQ
	YeREUtwdbVKVExih6FMrEtkPl4=; b=rvAIdh40B87eetq0f8eCDEU40dHn7Rupx
	PGaNgXdpKnkePth9rNWYpMZ7wBwja0lZLld4NBCRLMSfvKj3Fqf+SgpUlX4zRIBP
	CPcBbUAJwEm/duvldNVVlrGIu5a2QKAZ83VE33SN+GTbqgzYtgUp/CpOe2qVE/Kh
	S0V2x1szq3za5kNmrUmsgkkCxB3TL2M0LklqwOWRVJnkIQBk6gQUjrCu1diNJcDQ
	Bf6b8EzsypeMfroQ8U9N9JT8dnvXiB69HOoF44So56UTLPs7MbEVOiqxwLaFD6bn
	3GYyKwTxm0EOtdpfQLNFg+W4FsYCzzL7Ab6XH4xHHOhYJevHAVPqA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7qrvc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:30:01 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YgMS065215;
	Wed, 9 Dec 2026 09:30:01 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84j266-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:30:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99TxTW32375526
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:29:59 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 64A7E58062;
	Wed,  9 Dec 2026 09:29:59 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2D7DE58054;
	Wed,  9 Dec 2026 09:29:54 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.34.27])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:29:53 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v2 4/5] powerpc/crash: Remove obsolete update_crash_fdt()
Date: Wed,  9 Dec 2026 14:58:40 +0530
Message-ID: <20261209092837.707973-11-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209092837.707973-7-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX2EpsNTTUC5d/
 yOgwmwKu3GiVI4eGUUFPM377LPpwzsWehXItr7owo1ku6jI/VBbcjxZYb75Bo1KizVewjLjZqbk
 i5N+BsurWlM8hAgPZdY31cvMvqaMmaGG6xVQIHaSFo9uhHfU/TNbIfAL6BEvl/Ah77bDU/ZCbEl
 fIruFrsH5jF4TmF5eftDq45piU5vCiDVX26rAYLDYLWWTxamTFv+z/BlRdMkfMgiseN2k0xcdt5
 2pMGBDRqjSvo0bc2h2ZgYzQ9+oNc/cbm0Asqr/glVbgpHDFEri2Wll0JMuWBIYarSQ9/BxySheG
 9sftcKAnc9C5KX8TlkPYOgEM1zL5eZWiJHBYvq4JA0pJh/5uefzBPPOClEqvkdWuve3Z1msUQNA
 bB7O4HWmX6xwlvnaCkFVt/R1P5RlBb9PStXWuyB+T1q0aabCOy4SGGgU88o7RnBdk8ZjzHhfO3t
 SX+wHDc/5a7PFPO054Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX9FqlkYeeKjZI
 WP7Q/hQdMBrVmQjBi2ncquSeB7Lf409H1ODPPzic6xrBo33aMfzF+/2u8d1pz9QFJJXSDUbjURw
 qMqkeIw7FGxS3qB2QG/5ZBVXAGfAWps=
X-Proofpoint-GUID: DUhYHLTfXSm3_dLXVrmTCz-FEJKFhIla
X-Proofpoint-ORIG-GUID: 1PW83w8WQsWhPKERuG_4w9HB3LSsfHGi
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b191f9a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=UiIhwAt2Cc2f1gSrlzkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093017_655361_8C022903 
X-CRM114-Status: GOOD (  24.12  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPU online/offline transitions (which trigger KEXEC_CRASH_HP_ADD_CPU and
KEXEC_CRASH_HP_REMOVE_CPU in arch_crash_handle_hotplug_event()) do not
change the set of CPU nodes present in the device tree. FDT /cpus
entries only change when CPU cores are added to or removed from the
partition via DLPAR.

Now that crash FDT CPU node additions and removals are handled directly
during DLPAR CPU hotplug via crash_update_fdt(), remove the obsolete
update_crash_fdt() and get_fdt_index() helpers from crash.c and skip
CPU hotplug events in arch_crash_handle_hotplug_event().

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/kexec/crash.c | 77 ++++----------------------------------
 1 file changed, 8 insertions(+), 69 deletions(-)

diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
index 775895f31037..c965cbc61937 100644
--- a/arch/powerpc/kexec/crash.c
+++ b/arch/powerpc/kexec/crash.c
@@ -16,7 +16,6 @@
 #include <linux/delay.h>
 #include <linux/irq.h>
 #include <linux/types.h>
-#include <linux/libfdt.h>
 #include <linux/memory.h>
 
 #include <asm/processor.h>
@@ -555,63 +554,6 @@ static void update_crash_elfcorehdr(struct kimage *image, struct memory_notify *
 	kvfree(elfbuf);
 }
 
-/**
- * get_fdt_index - Loop through the kexec segment array and find
- *		   the index of the FDT segment.
- * @image: a pointer to kexec_crash_image
- *
- * Returns the index of FDT segment in the kexec segment array
- * if found; otherwise -1.
- */
-static int get_fdt_index(struct kimage *image)
-{
-	void *ptr;
-	unsigned long mem;
-	int i, fdt_index = -1;
-
-	/* Find the FDT segment index in kexec segment array. */
-	for (i = 0; i < image->nr_segments; i++) {
-		mem = image->segment[i].mem;
-		ptr = __va(mem);
-
-		if (ptr && fdt_magic(ptr) == FDT_MAGIC) {
-			fdt_index = i;
-			break;
-		}
-	}
-
-	return fdt_index;
-}
-
-/**
- * update_crash_fdt - updates the cpus node of the crash FDT.
- *
- * @image: a pointer to kexec_crash_image
- */
-static void update_crash_fdt(struct kimage *image)
-{
-	void *fdt;
-	int fdt_index;
-
-	fdt_index = get_fdt_index(image);
-	if (fdt_index < 0) {
-		pr_err("Unable to locate FDT segment.\n");
-		return;
-	}
-
-	fdt = __va((void *)image->segment[fdt_index].mem);
-
-	/* Temporarily invalidate the crash image while it is replaced */
-	xchg(&kexec_crash_image, NULL);
-
-	/* update FDT to reflect changes in CPU resources */
-	if (update_cpus_node(fdt))
-		pr_err("Failed to update crash FDT");
-
-	/* The crash image is now valid once again */
-	xchg(&kexec_crash_image, image);
-}
-
 int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 {
 #ifdef CONFIG_KEXEC_FILE
@@ -622,16 +564,12 @@ int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 }
 
 /**
- * arch_crash_handle_hotplug_event - Handle crash CPU/Memory hotplug events to update the
+ * arch_crash_handle_hotplug_event - Handle crash Memory hotplug events to update the
  *				     necessary kexec segments based on the hotplug event.
  * @image: a pointer to kexec_crash_image
- * @arg: struct memory_notify handler for memory hotplug case and NULL for CPU hotplug case.
+ * @arg: struct memory_notify handler for memory hotplug.
  *
- * Update the kdump image based on the type of hotplug event, represented by image->hp_action.
- * CPU add: Update the FDT segment to include the newly added CPU.
- * CPU remove: No action is needed, with the assumption that it's okay to have offline CPUs
- *	       part of the FDT.
- * Memory add/remove: No action is taken as this is not yet supported.
+ * Update the kdump image.
  */
 void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 {
@@ -639,11 +577,12 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 
 	switch (image->hp_action) {
 	case KEXEC_CRASH_HP_REMOVE_CPU:
-		return;
-
 	case KEXEC_CRASH_HP_ADD_CPU:
-		update_crash_fdt(image);
-		break;
+		/*
+		 * /cpus device-tree nodes only change via DLPAR, which is
+		 * handled directly by crash_update_fdt().
+		 */
+		return;
 
 	case KEXEC_CRASH_HP_REMOVE_MEMORY:
 	case KEXEC_CRASH_HP_ADD_MEMORY:
-- 
2.52.0


