Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA01606A32E
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bgxGlvqx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGnua5zk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=trqq+OOFdru/BoUAU8C+yAALrG0YCyslrsJ9MmDJzk0=; b=bgxGlvqxsfLJfFJ1I/uco0HqNq
	NtxrOzW64o1+4qdnJctRQXy1BPqDSmBKJMDz06IMgezGTvwxsBcKdyDxwIB8OgL6m3eEZd1nuv8ox
	3JYnN7vTgpXGq/l2q/qll4avVOlwAeY5ZMNGCIuze+vMBLOJH7bfVFERqMth+FWzRlxBi+f6iO5r0
	PizQeNYNXK8YEVcplbHn2WHYKJYwt4/xcFVGyDkKwfrOFA9ib6NO1dra92PwsOkmzFERL/piTnd+F
	pmLffGM5fNRJt9FeHpPWgeO8WMzzDJp88Uv69DNxhuISiW1P+HMMyRl6sankRyhJzMjcqWDupkKcG
	oXXh1fiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd2A-0000000EwR8-2M4U;
	Thu, 10 Dec 2026 12:14:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd28-0000000EwQc-43xV
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:14:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 31ABD611C0;
	Thu, 10 Dec 2026 12:14:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A13F1F0092B;
	Thu, 10 Dec 2026 12:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904839;
	bh=trqq+OOFdru/BoUAU8C+yAALrG0YCyslrsJ9MmDJzk0=;
	h=From:Date:Subject:To:Cc;
	b=OGnua5zkNYRXkqHaNly+CRconvkZuyHoRK/Wr5ntRjFGqxECdkydjMsGf6uAmrg6b
	 wgupjy4aojOaNuSOKo6rk7c10pBiDd2yBziK6cyrKANS2RZLjlgw3CJU1BIQj/b1LB
	 PqtCFLbLfNugrfJHl+5xwMFxa23XAiE7xEA3eKDR8pg1GRosT5Axew3ToVdm3CoCMj
	 J2kDKa7sMmoc8cGMsq7oIMjmt6l0JWBPKhcKmjorENsWr1A/LOCISWon81PSvNYoVz
	 CysolGwqc83QklRYNxNmDYcCjuZ6+0mWXDzR91TpZcswNzXMNOsfr4AWe1LYpNQmP5
	 8FajvciMWC0OA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 10 Dec 2026 14:13:52 +0200
Subject: [PATCH] kho: clarify that KHO is an expert feature
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2oEkUKX+irjIY2pGISmZKIHSf
 zfR5bncc3YQKkwC12mHQh8WzqmDPk3go00PQg6dwShz1kYrfMWM1DYqFUP2guvsFkt6voRFQbe
 2Qiu3X/F2/7O83ZN8HZnxcFYIXbHJxzElahWO4wsDJxvuigAAAA==
X-Change-ID: 20261210-kho-expert-docs-f5b9ae157d90
To: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
X-Mailer: b4 0.16.1-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO can affect workloads even when no KHO kexec is performed, but the
documentation and Kconfig help do not warn against enabling it by default
on general-purpose systems.

Make it explicit that KHO is an expert feature for controlled environments
where its impact on the system and workloads is understood and tested.

Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
To: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
---
 Documentation/admin-guide/kernel-parameters.txt |  5 +++++
 Documentation/admin-guide/mm/kho.rst            | 15 ++++++++++++++-
 kernel/liveupdate/Kconfig                       | 15 +++++++++++++++
 3 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index cfa5f18a6fb52..dc6ff8068c350 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3021,6 +3021,11 @@ Kernel parameters
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
 
+			KHO is an expert feature and should not be enabled on
+			general-purpose systems by default. Enabling it restricts
+			memory use even if no KHO kexec is performed.
+			See Documentation/admin-guide/mm/kho.rst.
+
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 902d171a780af..72806d7e24ed2 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -7,6 +7,15 @@ Kexec Handover Usage
 Kexec HandOver (KHO) is a mechanism that allows Linux to preserve memory
 regions, which could contain serialized system states, across kexec.
 
+.. warning::
+
+   KHO is an expert feature for controlled environments where its impact on
+   the system and workloads is understood and tested. It should not be
+   enabled by default on general-purpose systems.
+
+   Enabling KHO changes how the kernel manages memory and can affect
+   workloads even if no KHO kexec is performed.
+
 This document expects that you are familiar with the base KHO
 :ref:`concepts <kho-concepts>`. If you have not read
 them yet, please do so now.
@@ -20,7 +29,11 @@ need to enable if you would like to preserve their respective state across
 kexec.
 
 To use KHO, please boot the kernel with the ``kho=on`` command line
-parameter. You may use ``kho_bootmem`` parameter to define size of the
+parameter. KHO is disabled by default unless the kernel is built with
+``CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y``. Use ``kho=off`` to disable it
+at boot regardless of this configuration option.
+
+You may use ``kho_bootmem`` parameter to define size of the
 boot memory regions. For example ``kho_bootmem=16M,512M,256M`` will reserve a
 16 MiB low memory bootmem area, a 512 MiB global bootmem region, and 256 MiB
 per NUMA node bootmem regions on boot.
diff --git a/kernel/liveupdate/Kconfig b/kernel/liveupdate/Kconfig
index f50daee8eff07..12cd1792e5dba 100644
--- a/kernel/liveupdate/Kconfig
+++ b/kernel/liveupdate/Kconfig
@@ -14,6 +14,15 @@ config KEXEC_HANDOVER
 	  to keep data or state alive across the kexec. For this to work,
 	  both source and target kernels need to have this option enabled.
 
+	  KHO is an expert feature for controlled environments where its
+	  impact on the system and workloads is understood and tested.
+	  When activated, it changes how the kernel manages memory and can
+	  affect workloads even if no KHO kexec is performed.
+
+	  See Documentation/admin-guide/mm/kho.rst.
+
+	  If unsure, say N.
+
 config KEXEC_HANDOVER_DEBUG
 	bool "Enable Kexec Handover debug checks"
 	depends on KEXEC_HANDOVER
@@ -45,9 +54,15 @@ config KEXEC_HANDOVER_ENABLE_DEFAULT
 	  features, such as Live Update, ensuring the mechanism is always
 	  active.
 
+	  This option is intended for expert use in controlled environments.
+	  Do not enable it for general-purpose kernels: KHO restricts memory
+	  use even if no KHO kexec is performed.
+
 	  The default behavior can still be overridden at boot time by
 	  passing 'kho=off'.
 
+	  If unsure, say N.
+
 config LIVEUPDATE
 	bool "Live Update Orchestrator"
 	depends on KEXEC_HANDOVER

---
base-commit: a478b8f3ad4a31ae8b4e1d97f13768cf82e3e56e
change-id: 20261210-kho-expert-docs-f5b9ae157d90

--
Sincerely yours,
Mike.


