Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BF9606A31D
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C6Gb8sVe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed5hWi9A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LSsAnW7IoIrpEv425WZRB6UDyrSSn59CE51kubnkiSM=; b=C6Gb8sVe7O4nII
	IMSQvNBXFKaL+aoP840XSRLND0CttbIfzWbEIOKaYLF1tWQbaaGj6Blxs3IvgSoVtcCYnFraXR6CA
	t4bTeTOz46mq2JmWo5SXLJ4dBIeoktj8HblOsOhpTpAIsNXIP2eKT4UUiFQwMDPEtQejM92j2iowh
	xcIVLb5uPRQV6jiWGWFauWZzgMCq7Gx4Mhyv5A6vxn7Uidjb5gmftyC0+zP96Jb0bs21xyzwL05PN
	qWq+qRAGGnflKMgbPjgRN3wE+TkOXzOCxAUGzvOB2hSklBkaFFl6c8lwS4VdkOP/UQ8QteVleMxIm
	GIqpyvDIDznSu5+Yf3eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0S-00000005Ww8-3wba;
	Sun, 13 Dec 2026 18:09:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzr-00000005Vz0-3Kxw;
	Sun, 13 Dec 2026 18:08:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28AB9615E5;
	Sun, 13 Dec 2026 18:08:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2BE1F01562;
	Sun, 13 Dec 2026 18:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185311;
	bh=LSsAnW7IoIrpEv425WZRB6UDyrSSn59CE51kubnkiSM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ed5hWi9AS8dCyQgEDWew/aMXSA/MtzcznjhL9cKD8yYZB+0c3nD5YwpeqjQKu3kD5
	 NXIZeK+1yV0G2y/2M9BA8JTi3Jai108Legd0HaMxMhrvBDQ6sWk2u5R9qSUiFeGkGC
	 nJyCqLawnsXFj9nO0V1+PGZIDrpU97oQI3302D8lgVyfTSiKmXZDrzUSl99t3Xv0vh
	 Zm5KyYKYFeJwMhkiuYY745oa5FKZ6ZkUpkojC5JM4qEuYMGXPyI/TULWPkSFeYIudm
	 xwJ2LIT6QfgI9ECjX+pM0SsLDnx6JfoJfezzehtw32HCssIh0Y9EaPa0nz6hpXVsF6
	 ++h7m40+xcN3g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 13/18] selftests/liveupdate: pci: Add a test with an
 endpoint on the root bus
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-14-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-14-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527480.320979.9435948084691670651.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=527; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=mivpdG8y2cbny0Y7jHMBHP6LgFH1ef8bhvtME4AXRiU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8Crt7csn789HOpcM1JGQ3MccGPIF2KYcsuy
 zKAHqglayWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAgAKCRC7dyhM23N6
 3vfiEACAL507Wz5/bVQ5n5+zDXHUnOB5TMucMoXigl0FgA/Q1/SK4zAt2/wXg3xcvXBiVI3HIrI
 cJUTVDUdNGywYXiEghyxlWAcRKmlWoCqjjADmrB8l+UDNsVxOMo6pmo+j4FfwRLHaIqFqWjyOiI
 JplBEUsTCnq98JDNTTH9Rcp4xnD9RXhf5+i3Kc7OdyIOIn9l5yjJ4jjnYSok0E8Vz0+AXbXhEJM
 UG9qK4/xwgLM8UmGnbfvoFrt64aeXH5sH4uFWfLx580HIS05Vk4sPLMwBzifVL4tbDt+2E2lutG
 Q7VjPmFuBTLeXz8diX7k4lnJVYT9b2BxcVJQMu3aykHjrOrVLYcDfYTZKfabrDGogX/WdsBywGK
 BModFMsJ6loWc4M60UYsxxsdU2sU+tVr0UnnT89yWGrxA8gD7ckksvSPDmwWdYkgSxAKqcSliKg
 eg5jW0vHxFcqg7uBQdEN4x80rYyxYLUQG5jwxgq2PyqxjDv40z/CYCeXLkcq4l7TDUxVUki7Frr
 VmFvRWZzKuSWGfUhOWw0Hq01d5iWaaxupkzgLVzzLl4o2HW0J9hTfXbjQuVYGiP1sU4iMUEmM1U
 yGrA/1D7vhTQx2AAE8vpVirZwKeOrpBqF8F672XMiHl1Cg/8gkJzU6QE0xtJRTJoW4OFsA9n+vU
 +E6LnEH6qmhr42w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 00:39:50 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that preserves an endpoint on the root bus,
> i.e. with no bridges above it, next to a control endpoint on the root
> bus.
> 
> QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
> the same bus as the IGB itself, so the two endpoints are placed at
> devices 2 and 4 to keep their VFs' routing IDs from overlapping.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


