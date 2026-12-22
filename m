Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA47606A333
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZCMSTeNG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er3cJG/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M1nKmQxgSyYzjxK56D5xoYY0AaAB8g5L980ObFLVgTw=; b=ZCMSTeNGH0Rx0n
	qlnMfJm72LDMO+7h4iCTX7iULO5Y1G+Sh8KBdbBFsLWCXAL3UqQ25/Km6BOERGkQusdYvOXYZ23iW
	AnPnIp4NXbveJ4IXFbc3mohj3yp1gVArc7oi1njoYEK/UoazjSh8x39SzN44FUsemTgnFFyKgbE/Y
	ATcB6IzavefsllhGHQp6Q1TF9JaaAMhVAcwcwCLqnOs49PiR/5EG0otSIpy98QZrOz47WMb3hzNe1
	Np+ebkdtVFxbjrukyEqLhoTQPA9DkTuREzVLwGLCTtwTiRD0MsOmvOB/o4QAaoa0aVxA7iVWOCEts
	F9lZZlPilrskriym3Piw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOc-00000009eYD-09hy;
	Tue, 22 Dec 2026 04:22:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOa-00000009eXo-494s
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 04:22:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8447447C8;
	Tue, 22 Dec 2026 04:22:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802041F000DA;
	Tue, 22 Dec 2026 04:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913360;
	bh=M1nKmQxgSyYzjxK56D5xoYY0AaAB8g5L980ObFLVgTw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Er3cJG/25zmjV7tHWuoEGpUXrAFpOZKbSe1R2E0jy7Ju53BiVrXSHFv5nzSDrTbtV
	 mMoNNka+EH00nSk8IPAu5a06alS+G9KU8ezUg+Mle5ia07dxq2beRnws+yrTfwR+Rx
	 q58dLHzEUPlDBgC2++sbrin4FZISePY1pW6FPwCLV1jkjJ709QAOEKDcKw1kVk0V61
	 jcwPbvSmiW1gs6XPGH61DPKCIqJb/RyVkpTFHrM3K6PpW5EypmYPRZVgKFTYUQ92a8
	 j6hOk6vFVa735QMLwN4N/o8hPRDHWcypOHduwFLONEIu5N/R2cXbSC5H7FMgLA3p28
	 Av7SFd5qLBwiA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 02/27] vfio: Export various helpers from VFIO
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-3-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-3-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334513.2593083.6833484114579500474.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=577; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Y+jXxlTDWvBONe3hOUCAHauI2pkIaLP20+Gi180gXaU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsH7nSffwUcpRU4X+vQTyu0NAxMr9Rd+69CA
 W+m2uacwUOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7BwAKCRC7dyhM23N6
 3qyMD/41y6IAPah208zMdUJ6Kq97MXLGKsHId3kp2FAOi/V/59Bi0gtwgJT442CcH41IeZpOwK5
 1CVXetfI4XXG5ycl8SxVtzu4Gcm5yMgmMCRROJ6bueRe0+n3wJpnt/0T3Bjg94G3zVoc7hu7GlM
 fL4XYzJ7GSlSmSw32/FgpbW+F7OnTG5HwS3IlXNWrSB+PnN6ukzWTDMzKSFOYJhiJulX7hqkzk/
 h4yYMm6snT0HFlmUDQ9vbWFhc2GU9xunFa7LQXk1K53Mp3aWoCb1dfu4dCLu67qx49NKotq36e+
 nqdNlt4h0wsKr9Dz2i7gPBKepiC0xKSGCODC+YlLnzptVFhGRbMDNGwJMFNJeqCCNrgCtJ2sNuO
 fmw4Qf5aP3JB0Tlubo8Wiv4FuqamaLPg4BUIK0FmFPNERnBZ0W9XdAgaNZbNu82KogH3K1eRsGQ
 mTHMmUWWza2vcegAPzO+Wh2SWRjUGQZW6cJZhgJinBAXJRcGPbcL1PeRoN47zJk59MI6gLXKhv7
 mHW3ZSEgqmwuF5++2gGjMt5PVqek4g31jJ4t1Y5JXBWhmXGJbaIJszdBh6Fl2gS/jcLpUk8K/yw
 QyAssP4jup5geaSTsrdxTYT55rfBjWQRI2COGp1wT57FBrMTBSQh8ogny1BjFsGcEYxG952KQf0
 I/LYvxDw/5LlKJg==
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 02 Nov 2026 07:36:31 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> The upcoming VFIO live update feature needs to access various helper
> functions for its logic which are not exported by default.
> 
> Export vfio_device_from_file() for other modules to use it, and make
> vfio_pci_ops non-static so it can be accessed within the vfio-pci
> module. Remove static from their declarations and add them in
> include/linux/vfio.h and drivers/vfio/pci/vfio_pci_priv.h header files.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


