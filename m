Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B06606A32D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZaBBXz/o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=S2asJKuM;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CuakHzZu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GLF1TvBxVvua/TyL3e/T8GwPrifgtTdBjTgZppMQocw=; b=ZaBBXz/oTOSyrR
	z4wqeomrZkp6+V/EY1g29+1YniHqQJafnJes3ZD7if+f8OgpmKo+nXWa3I+wdcii3FwhKPSxhQv/q
	fJ4XVSFQGAdwfWfiDMeHawBrACU68UXP+PFOtyeOgRaFYDXClhorhMCoL0+AXGcxNfMsIKJI5/055
	j5KX0q9P0vw5elJRophulxX61poWPx6fztUDMQLk0liFws4vgfiwjM9bkcWcinY1e4p0nClhwIPoa
	eD10tQOxQr2Kj1QT5CLYNM51kMCutTxqpzRNEqiFw6HsB1p/ge6QbuVjKXCn0S0zqx+CNld6y+A/j
	Sn9JsqaM+Ld7LCxE8rrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE0A-0000000BOM6-30oj;
	Wed, 09 Dec 2026 09:30:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDzv-0000000BOFt-44ul
	for kexec@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:30:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=GLF1TvBxVvua/TyL3e/T8GwPrifgtTdBjTgZppMQocw=; b=S2asJKuMR+RBvxNch/FftW5b0S
	uTekGA9lOugdANnSAgBcNqZs/U3WbQl5lVMnQrxyxuIWA1d73NzdQMaHWZ9An6qvkdQk4HhNuhYYz
	mUKINVEG1rlJV5WD3UKw31P4l0K3LUbT5cY6/5XqKyEgl4TD3A9xkEhT4m8twJ5uBr0fIsFjZH7Ot
	J3uZjaRmkb83JzlSuN2B1AezU8gNkngWCm8b7vTyw0JerKuxDdqab75tVZ95lpy+xDZFWipmwHVc0
	B4BTdck0KQeUZDFyYzoklxBOT7GP7tD2eCQSllZujwDAKMGr6bzCQpF3476UK8wI1lWy7GShUzpLO
	ADW+lA3w==;
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDzs-00000000YRm-2FK2
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:30:02 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980ItT3179569;
	Wed, 9 Dec 2026 09:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=GLF1TvBxVvua/TyL3
	e/T8GwPrifgtTdBjTgZppMQocw=; b=CuakHzZudrkvdSlYY/7Fm/1kLZurpnbJt
	aGY9MA4QhYGpk3i7ngxpw/tRNTpAn3ENAh6qVfkJ4LDwSDXD8iKChZY2qWz2888t
	mE+hmzJxujeIXTUntefiXN92MLZJ+8lyNDMBO5lxltYgnWzmbDgo/4EgsEKhN1SH
	HrpIZqk0zWApoe7durQvLDKJOsY7id060u9kVg3ZC0wGL9fJggqlRByZ/PyQ2J/6
	S0cDtZFXa1MV0EQDrYUiL3rHeowfP0YeVepLTIT+iZYpJe696HmUC42j/J1zNSQX
	Vu/hhkfvGOtRUSPoHW7uxBB1EZxBLSVWXnwKd2JhjOKqmA5garNvg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qfb1b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:42 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YgHP1084952;
	Wed, 9 Dec 2026 09:29:41 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjma27-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:41 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99TeuH21824140
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:29:40 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B76A58062;
	Wed,  9 Dec 2026 09:29:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EC5335805A;
	Wed,  9 Dec 2026 09:29:32 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.34.27])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:29:32 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, Nicholas Piggin <npiggin@gmail.com>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v2 1/5] crash: Add crash_update_fdt() helper for architecture FDT updates
Date: Wed,  9 Dec 2026 14:58:37 +0530
Message-ID: <20261209092837.707973-8-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209092837.707973-7-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: dwKqJAORQRitylpHh9wWi1Qf0prJpvCl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX6ok5qtfYrc1Z
 D6c7jdzcuODB0krruOJQ+OGkCOSyt3YwL7YkrE7GOSjMnLVyuKqLQ6aGmjl5aCfnMEUF3EYFf/9
 85FVY+elS3eNvHbOjpIOIMZI7z52cDsaGrl61mjnPeppcHz0oL9nwOUEzjDjqskhq5InJzx18jY
 YvJoQPayXL8k16fr/Mltkr4GBLlE883YOgndC2vNCbU7PteaJP78/5rHsMieyoAkXobJbKB8Tuj
 sPHxD9qJuIlXva6bNWmdfwBxvwxQJiAGQf15lVBbwaqke1pkB3vPmGUY1hcBroTkgtdrwhsxefa
 gH9Kemq5D5S4S88gqxVNHQfCYrU+4OqWZKCL3F4nnjHxTz3PVri6yDcn/OVlPSe8UJ90h51Rg/b
 BBMbGoNDCq48uMUFIiaTJPmX7MlkqvU6hikb2qfopeZIWyGc/3gAwBOWSFwQEB2EwvwXY8p8l/t
 9UGPjkfDhJjbQ45FUNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX2xsQ8ayNIpkg
 ncp29G58vwlrKn8g4tD3GvAiLE4PRDd6on92YVogx6lkE4GGpi9hrqBV4Z/RjfJqWHdiog/FeF7
 CAPrvwiXSj3hM4OTWWVbWB/1mn8a4HY=
X-Proofpoint-GUID: CQQlglNRsDP1rBin6my1ugB6VfpYoMuQ
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b191f86 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=j8976qJXMv3_3LI5aYIA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093001_252049_CFC4AE5B 
X-CRM114-Status: GOOD (  19.86  )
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

Some architectures (such as powerpc pseries) modify device-tree CPU nodes
during dynamic partition reconfiguration (DLPAR) rather than on generic
logical CPU online/offline transitions.

Introduce crash_update_fdt() and an overridable arch_crash_update_fdt()
hook so architecture code can update the loaded crash kernel's FDT
safely under crash_hotplug_lock() and kexec_trylock() without racing
with kexec_load, kexec_file_load, unload, or panic.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 include/linux/crash_core.h | 29 +++++++++++++++++++++++++++
 include/linux/kexec.h      |  1 +
 kernel/crash_core.c        | 41 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 71 insertions(+)

diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..9c79eee0c721 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -38,6 +38,19 @@ static inline void arch_kexec_unprotect_crashkres(void) { }
 static inline void arch_crash_handle_hotplug_event(struct kimage *image, void *arg) { }
 #endif
 
+#ifndef arch_crash_update_fdt
+/**
+ * arch_crash_update_fdt - Update the loaded crash kernel's FDT segment.
+ * @image: Active crash kimage (kexec_crash_image).
+ * @arg:   Architecture-specific opaque context passed from crash_update_fdt().
+ *
+ * Called under crash_hotplug_lock() and kexec_trylock() with crashkernel
+ * memory temporarily unprotected. Overrides should only update the FDT
+ * segment and must not modify image->hp_action or image->elfcorehdr_updated.
+ */
+static inline void arch_crash_update_fdt(struct kimage *image, void *arg) { }
+#endif
+
 int crash_check_hotplug_support(void);
 
 #ifndef arch_crash_hotplug_support
@@ -98,6 +111,22 @@ static inline void crash_save_cpu(struct pt_regs *regs, int cpu) {};
 static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { return 0; };
 #endif /* CONFIG_CRASH_DUMP*/
 
+#ifdef CONFIG_CRASH_HOTPLUG
+/**
+ * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
+ * @arg: Architecture-specific opaque context forwarded to
+ *       arch_crash_update_fdt().
+ *
+ * Acquires crash_hotplug_lock() (a mutex, so callers must be in a sleepable
+ * context) and kexec_trylock(), unprotects crashkernel memory, invokes
+ * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, and
+ * re-protects crashkernel memory before releasing the locks.
+ */
+void crash_update_fdt(void *arg);
+#else
+static inline void crash_update_fdt(void *arg) { }
+#endif
+
 #ifdef CONFIG_CRASH_DM_CRYPT
 int crash_load_dm_crypt_keys(struct kimage *image);
 ssize_t dm_crypt_keys_read(char *buf, size_t count, u64 *ppos);
diff --git a/include/linux/kexec.h b/include/linux/kexec.h
index bac11e940e74..a40ee43eae6c 100644
--- a/include/linux/kexec.h
+++ b/include/linux/kexec.h
@@ -526,6 +526,7 @@ static inline void __crash_kexec(struct pt_regs *regs) { }
 static inline void crash_kexec(struct pt_regs *regs) { }
 static inline int kexec_should_crash(struct task_struct *p) { return 0; }
 static inline int kexec_crash_loaded(void) { return 0; }
+static inline void crash_update_fdt(void *arg) { }
 static inline void *kimage_map_segment(struct kimage *image, int idx)
 { return NULL; }
 static inline void kimage_unmap_segment(void *buffer) { }
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..320863c76910 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -731,6 +731,47 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
 	crash_hotplug_unlock();
 }
 
+/**
+ * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
+ * @arg: Architecture-specific opaque context forwarded to
+ *       arch_crash_update_fdt().
+ *
+ * Acquires crash_hotplug_lock() and kexec_trylock() (retrying briefly while
+ * !kexec_in_progress so concurrent kexec_load/kexec_file_load or memory size
+ * queries do not drop FDT updates), unprotects crashkernel memory, invokes
+ * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, and
+ * re-protects crashkernel memory before releasing the locks.
+ */
+void crash_update_fdt(void *arg)
+{
+	struct kimage *image;
+
+	crash_hotplug_lock();
+	while (!kexec_trylock()) {
+		if (kexec_in_progress)
+			goto out;
+		fsleep(1000);
+	}
+
+	image = kexec_crash_image;
+	if (!image || !image->hotplug_support)
+		goto unlock;
+
+	/* Needed in order for the segments to be updated */
+	arch_kexec_unprotect_crashkres();
+
+	/* Now invoke arch-specific FDT update handler */
+	arch_crash_update_fdt(image, arg);
+
+	/* Change back to read-only */
+	arch_kexec_protect_crashkres();
+
+unlock:
+	kexec_unlock();
+out:
+	crash_hotplug_unlock();
+}
+
 static int crash_memhp_notifier(struct notifier_block *nb, unsigned long val, void *arg)
 {
 	switch (val) {
-- 
2.52.0


