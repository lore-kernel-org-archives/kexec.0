Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B219A606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gT6x232i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=p9RhLdsT;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EJmPxWKj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MZutBJZRdOgmXXBkr9tr5uxrCOij5dZrdXFIGHo3y1k=; b=gT6x232ibWfrhp
	teh2DjyNWhp+6q7yfNNM1Xvs9l1cCFhTrJ5iskKywtwI+ToRjacIVW92pDoB7CBCK0/zQu/fHlLAB
	Yk3YSuwhrAhpENbwk6lYVs/Wid/NWBL4WivxGKdGfuZyweIAVEODbh7IS/03L9Uqf/MVoSQ7wKVGz
	WBSwXTGfjFT7CkZ4JeOcvCB5h+chtrrcEIyZHTZbPWL/ag1mXEStzWfm/RNmXzi1z3cnSHOLmbJrw
	Q8V6mKEcdfAVnn0YPuxOg6NZE7b7J2bMNjjQmGeM8XTBjAUC4B8Fd2Q4hZ3tPPI+d5CfYQheyeA9u
	ehrgsn0jMOoUwN97vIWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE0A-0000000BOMH-3i9f;
	Wed, 09 Dec 2026 09:30:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE00-0000000BOG4-0h2d
	for kexec@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:30:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=MZutBJZRdOgmXXBkr9tr5uxrCOij5dZrdXFIGHo3y1k=; b=p9RhLdsTZ8chsG7xm4q4zw7zWG
	qvHh6X7H2FG6PwHhQJENy/iCJoF7v/x2aXJbva5UVN4LZzhbxN3g9xT/UmuJOJN7o3jFfXkXsquF0
	KOOhc9PTwkYtBM2ag2F/boelz0vlJBX4kdDi7k91roqIx2dZXl+4eyQLJ59tvHJAFYdS4RU2QDLPE
	+T/shXDmfjfiipkW8ONBAyKpwBwgaEkw/Y+NJ+iO4Gbrl4b/XqjU8tZCUE/yn4ojmJxbmILcjTJSC
	G0SSeTQwWA16LVXLAMT8DyYQnqCD+Xkoa0nanTvFMzPFHR/q6rvaIc/Jhw+paQ9OZgjQ0/YA7Vt50
	XZsjt9uw==;
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDzw-00000000YU3-3nMR
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:30:07 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980GQW3180978;
	Wed, 9 Dec 2026 09:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MZutBJZRdOgmXXBkr
	9tr5uxrCOij5dZrdXFIGHo3y1k=; b=EJmPxWKjjNuZEMH/J27CNHbVq8hVQBXAB
	G8tHL2YZYSUiUZMacrj5iXHPpCaVB2Yd4BVs1MR/RfB5sez5kqWwHGTkOHYA8UGR
	NEKSzRMYdvxDnF4GOPG142IauyoRpETPodKPT2sH2kGOqSZO2+5LKPlcBu/d6YZ8
	HMRJg0j+bjfU4H8dvhbP82dA3Xe/Duz1CtNjCVT0hXDZ1TB7GigyNLba9tWzdEC8
	OfplulDQ3m7YXXGEul1wghz394A1QAgwGfRd+dmd0jC905nZpQz5xvkOLes/iVsW
	UdG9Ja6Fcm3hnxj45sR9veW7XuqMmEu2QnSvKrvrV0aUw9t02kQHA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uew3w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:48 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YmAe1085293;
	Wed, 9 Dec 2026 09:29:48 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjma2f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:48 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99TkQV29885100
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:29:46 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 99C4958066;
	Wed,  9 Dec 2026 09:29:46 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5E83F58062;
	Wed,  9 Dec 2026 09:29:41 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.34.27])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:29:40 +0000 (GMT)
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
Subject: [PATCH v2 2/5] powerpc/kexec: Implement arch_crash_update_fdt() with per-CPU FDT helpers
Date: Wed,  9 Dec 2026 14:58:38 +0530
Message-ID: <20261209092837.707973-9-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209092837.707973-7-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+Ar92g2OSpuB
 BgBOurnNMC12S2MYbclufY9DQ+k7KA9+D0xwrQdWkCvmerlIlWWtEkDMRJwr6kiXPnPE7Iwulwl
 8ez3UZmiWYwUtUdDFUrcCQnqIghOXWNuBnj0lGnL6D1FuzLbYyizGusyl3vlNLDV9nS1dnGILW7
 SmhFQjhks03+gGQ7IEeNSWCTq4ejVeyD3ZvCV3U/bg36caZPOqe7Y7xVZxTMt1+0sD1OgQp3GTL
 lNmLkwX1b2I8cvUFi6/fDLHY5SJVjCikBWLMcdHthqAxGaqI4E8NMTtto5gSDYmTz7hXsTADjl+
 HBVRKb61/62tTf79jWCSO6Qw9x7dlfSyhzTWb+hZD/EVd4uHCWke51Uxj29NAs/LIJ4Az1pTOxi
 131BldyPW7XMCDKzDkISCfy/V7mTxcQi6ngKPdgWuQuuv3uRmMvbijce/sIflTq4fBX62nMY3Zj
 sgBdUk8CSwH7xnIJCbA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b191f8d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=bxcHfGTcvRxW3shr_DcA:9
X-Proofpoint-GUID: DUcQavz0dbbX5KsoNmPeK0HmvDwrs_r1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX4EOBV0MjLjbf
 Hz+buGxBj65UHk1+TfcGimUH15NEd8ujz6RREu1ocsQx92yZag9RuxKeUmMSFsUR9G/cNmJWK4D
 uCximSLKqxOE72gcouPDMjAPT0pRIGo=
X-Proofpoint-ORIG-GUID: 6ALlf6d30UuEjtubiQPdCOumxZudqmaf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093005_562111_53B498B1 
X-CRM114-Status: GOOD (  23.99  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement add_cpu_node_fdt(), remove_cpu_node_fdt(), and
arch_crash_update_fdt() in arch/powerpc/kexec/core_64.c to update a
single CPU node in the crash kernel's FDT during DLPAR CPU add/remove
events without rebuilding or reversing the existing /cpus subtree.

Validate the FDT segment size against both struct fdt_header and
fdt_totalsize() before modifying the FDT in place, check specifically
for -FDT_ERR_NOTFOUND when probing existing subnodes, and temporarily
invalidate kexec_crash_image via xchg() around the update to protect
lockless panic-path readers.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/include/asm/kexec.h |  13 +++
 arch/powerpc/kexec/core_64.c     | 144 +++++++++++++++++++++++++++++++
 2 files changed, 157 insertions(+)

diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/kexec.h
index e02710d6a2e1..0c97d8469e74 100644
--- a/arch/powerpc/include/asm/kexec.h
+++ b/arch/powerpc/include/asm/kexec.h
@@ -50,6 +50,14 @@
 #define KEXEC_STATE_REAL_MODE 2
 
 #ifndef __ASSEMBLER__
+#include <linux/types.h>
+
+struct device_node;
+struct ppc_crash_fdt_arg {
+	struct device_node *dn;
+	bool add;
+};
+
 #include <asm/reg.h>
 
 typedef void (*crash_shutdown_t)(void);
@@ -151,6 +159,11 @@ unsigned int arch_crash_get_elfcorehdr_size(void);
 int machine_kexec_post_load(struct kimage *image);
 #define machine_kexec_post_load machine_kexec_post_load
 
+#ifdef CONFIG_PPC64
+void arch_crash_update_fdt(struct kimage *image, void *arg);
+#define arch_crash_update_fdt arch_crash_update_fdt
+#endif
+
 #endif /* CONFIG_CRASH_HOTPLUG */
 
 extern int crashing_cpu;
diff --git a/arch/powerpc/kexec/core_64.c b/arch/powerpc/kexec/core_64.c
index 58c13a59b93b..15c662783ee9 100644
--- a/arch/powerpc/kexec/core_64.c
+++ b/arch/powerpc/kexec/core_64.c
@@ -559,3 +559,147 @@ int update_cpus_node(void *fdt)
 	return ret;
 }
 #endif /* CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP */
+
+#ifdef CONFIG_CRASH_HOTPLUG
+/**
+ * add_cpu_node_fdt - Add the node of a CPU to the /cpus node of the FDT.
+ * @dn:		      Device node associated with the CPU core.
+ * @fdt:	      Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already present), negative errno on error.
+ */
+static int add_cpu_node_fdt(struct device_node *dn, void *fdt)
+{
+	const char *name = kbasename(dn->full_name);
+	int cpus_offset, node_offset, ret;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0) {
+		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	/* Do nothing if node already exists in FDT */
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset >= 0)
+		return 0;
+
+	if (node_offset != -FDT_ERR_NOTFOUND) {
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	node_offset = fdt_add_subnode(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		pr_err("Unable to add %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = add_node_props(fdt, node_offset, dn);
+	if (ret < 0) {
+		pr_err("Unable to add properties to %s: %s\n", name,
+		       fdt_strerror(ret));
+		fdt_del_node(fdt, node_offset);
+	}
+
+	return ret;
+}
+
+/**
+ * remove_cpu_node_fdt - Remove node of a CPU from the /cpus node of the FDT.
+ * @dn:			 Device node associated with the CPU core.
+ * @fdt:		 Flattened device tree to update.
+ *
+ * Returns 0 on success (or if already absent), negative errno on error.
+ */
+static int remove_cpu_node_fdt(struct device_node *dn, void *fdt)
+{
+	const char *name = kbasename(dn->full_name);
+	int cpus_offset, node_offset, ret;
+
+	cpus_offset = fdt_path_offset(fdt, "/cpus");
+	if (cpus_offset < 0) {
+		pr_err("Error reading /cpus node: %s\n", fdt_strerror(cpus_offset));
+		return cpus_offset;
+	}
+
+	node_offset = fdt_subnode_offset(fdt, cpus_offset, name);
+	if (node_offset < 0) {
+		if (node_offset == -FDT_ERR_NOTFOUND)
+			return 0;
+
+		pr_err("Error finding %s subnode: %s\n", name,
+		       fdt_strerror(node_offset));
+		return node_offset;
+	}
+
+	ret = fdt_del_node(fdt, node_offset);
+	if (ret < 0)
+		pr_err("Failed to delete %s subnode: %s\n", name,
+		       fdt_strerror(ret));
+
+	return ret;
+}
+
+/**
+ * get_fdt_index - Loop through the kexec segment array and find
+ *		   the index of the FDT segment.
+ * @image:	   kimage structure of the loaded crash kernel.
+ *
+ * Returns FDT segment index on success, -1 if not found.
+ */
+static int get_fdt_index(struct kimage *image)
+{
+	void *fdt;
+	int i;
+
+	for (i = 0; i < image->nr_segments; i++) {
+		if (image->segment[i].memsz < sizeof(struct fdt_header))
+			continue;
+
+		fdt = __va((void *)image->segment[i].mem);
+		if (fdt_check_header(fdt) == 0 &&
+		    fdt_totalsize(fdt) <= image->segment[i].memsz)
+			return i;
+	}
+
+	return -1;
+}
+
+/**
+ * arch_crash_update_fdt - Update the FDT of the loaded crash kernel image on
+ *			   DLPAR CPU add or remove.
+ * @image:		   kimage structure of the loaded crash kernel.
+ * @arg:		   Pointer to struct ppc_crash_fdt_arg.
+ */
+void arch_crash_update_fdt(struct kimage *image, void *arg)
+{
+	struct ppc_crash_fdt_arg *fdt_arg = arg;
+	int fdt_index;
+	void *fdt;
+
+	if (!fdt_arg || !fdt_arg->dn)
+		return;
+
+	fdt_index = get_fdt_index(image);
+	if (fdt_index < 0) {
+		pr_err("Unable to locate FDT segment in crash image\n");
+		return;
+	}
+
+	fdt = __va((void *)image->segment[fdt_index].mem);
+
+	/* Temporarily invalidate the crash image while FDT is updated */
+	xchg(&kexec_crash_image, NULL);
+
+	if (fdt_arg->add)
+		add_cpu_node_fdt(fdt_arg->dn, fdt);
+	else
+		remove_cpu_node_fdt(fdt_arg->dn, fdt);
+
+	/* The crash image is now valid once again */
+	xchg(&kexec_crash_image, image);
+}
+#endif /* CONFIG_CRASH_HOTPLUG */
-- 
2.52.0


