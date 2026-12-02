Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C90606A31A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FHm2B+mZ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bg7+QIf0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c4dMKNuGCGq7rNCOYl/kD/nqYtxLMotRtuyP68qmlgo=; b=FHm2B+mZWjRQwS/noGIgqKBIUp
	odkAOrikANG416aJQO892w0a1TmTnAPbsKw7e/1ETPEtCcsOYK8C3A/20jTJ+Gze4A2wxj+hnJr4f
	UX4QTxTTxGIyIV3Zm8JCifSlGK4naUXCNcVZnONVFexNQcZppGPI+bzBGILrBt2ET/azOuDLrEDVl
	cV79J4D8xNDEkQCs2aq6ZtaBRyaBmDmKN3hC9iHaDIQTfa0QZcGRVA129vD4WHmT1OtTAS9ijikRq
	9S2E59bGcgjJCuPecfpyCS6QbtEYo6vZ2AHO0IiHlThXPwsMFL63jI8WnqC+eIdpCHTVW611k8TGs
	jaTziZQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYOX-00000009mU0-2EtU;
	Wed, 02 Dec 2026 00:40:25 +0000
Received: from mail-ot1-x345.google.com ([2607:f8b0:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYON-00000009m61-3dKf
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:40:17 +0000
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-8615bdcc5cfso11232444a34.3
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172014; x=1796776814; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4dMKNuGCGq7rNCOYl/kD/nqYtxLMotRtuyP68qmlgo=;
        b=bg7+QIf0QUZhAAjw/rioyHTEDu/9+HsGDljM4ZEtvce5LYaF/Iky3IonHokSjhhbs4
         RNIukC7WzzTy5mZUB7F2TXCCHxmLbLgRam+Z0ymOIT/erqMkdx/7NRv19EPZMwTDUZgI
         OdROeRp4peaYqw1Ac8io0YwQ/dagMOPCdRGN59Oow6DP1XaRniVKqxxvnFWqXj9iDadD
         OeD/1FzNfo/flI4WCHXdwQ0NW6EsJxEI87PA4NISu8zlqBpZUxugnm0njBRbzhxo+aFM
         YTyW7h3D/usDeGjyq6Zab3cGwjuRyXAf74ex01a3leazCInGTwl+jy1Ot92Km0iCqpqr
         rLAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172014; x=1796776814;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4dMKNuGCGq7rNCOYl/kD/nqYtxLMotRtuyP68qmlgo=;
        b=u23XyIImbt9lu55rTXmBqY4suBKKXz9YodaVxCu487wID0PPxj6GUX+8W/nHKHaDZj
         JXe2zdsJi4dtMFnWqLg+2DCG0zXmCfHtzCiOdCqw3sb4CjHyUlY34uzxAAeQ0Dy4I7Tt
         0DANa+k3DGnb0sxWrhynKVm4/Tp+8DNJ9kNTdptZ4qIkYX6lH/OljUS3KLJbRY6bU+WJ
         l1Vd+VrWteBqYfdBEi7QDaxu5uT1TUQhGo2Lr2QPLmZw98AOKD/v0lwxW/Oie4J1AraE
         GI8YmaOa9mDxyPlGz0wnx2Xn+vwoO06bDJ2RhWM9fn4udMys6SanouXJLSSgMy0wNGnj
         nusg==
X-Gm-Message-State: APuU4Z9/rl++6Nth9RAKrUqi6X64eJmMOYi0V/UlCSWtYiLSEJJJ40lK
	Ezjq4/UIpi4m/4qkf70HutPrGH+TGyT+qY9LHcC/jrjkdoJonAG78plqtm+JkAhud0xe0qJqc7l
	HmFSm/TUZpGrR/a5/9gKxPPwP11agcYAeDd2y29a2uO9rDxXFcL9gEAZmXymV5LtgcloF+Y7AJL
	GM2g9IirGBsWbwP8uDPvMcp1UfraRIUUrX4r+/qGtMOLqYY+tuQ3I=
X-Received: from iodz18.prod.google.com ([2002:a05:6602:6f52:b0:9c4:a4a1:b54d])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f46:b0:578:c3ab:6abc with SMTP id 5614622812f47-57a0ae27349mr46578717b6e.32.1796172013375;
 Tue, 01 Dec 2026 16:40:13 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:50 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-14-dmatlack@google.com>
Subject: [PATCH 13/18] selftests/liveupdate: pci: Add a test with an endpoint
 on the root bus
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_164016_011074_989BD6DF 
X-CRM114-Status: GOOD (  12.23  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a PCI Live Update test that preserves an endpoint on the root bus,
i.e. with no bridges above it, next to a control endpoint on the root
bus.

QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
the same bus as the IGB itself, so the two endpoints are placed at
devices 2 and 4 to keep their VFs' routing IDs from overlapping.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 .../selftests/liveupdate/pci/root_bus.vmtest.sh     | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
new file mode 100644
index 000000000000..e0d24a00aae7
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint on the root bus, i.e. with no bridges above it.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+# QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on the same
+# bus, i.e. devices 18-19 for the IGB at device 2 and 20-21 for device 4.
+pci_igb igb1 pcie.0 0x2
+pci_igb igb2 pcie.0 0x4
+
+pci_preserve 0000:00:02.0
+pci_control 0000:00:04.0
-- 
2.56.1.911.g883d8bcb20-goog


