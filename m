Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA691606A690
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 04:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VH9I6ahw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbyy2hFG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ceXx0YCQVY8t2BAj7oHXcS/ZyQbv1Lj3Z3sKAg8HRaY=; b=VH9I6ahw1+5yon
	ipEPj41yVk3zFhE/e7ZRu0F7dxEShiKgWE6FEzwwOTv/QQJxxpVNB9SdKWAp+/0yBcAW8HFynwJIO
	8pC5ezTPLY97AQVncnvmPGaxGdJxz+t3nGe6FPONt+gj05zumDPISiamtrCeQeKPOdz6C/KZKkj9y
	ZPwMNX2kxNGayrzy1+WeXDa6NvZNlwOoKCQcG8QiEdz5TpSSlYn4XACQ1H9ZCsMovnZq7U/iUXlq1
	849e4hN+UIk/pujikS6ONoTTce5fs86xAMDztBdy55EQH2leQZI8XS/51sGIczNapRujMkePzim7b
	HoqeNq5h5+fYXCTSN4kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOm-00000009ei8-1YW8;
	Tue, 22 Dec 2026 04:22:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrOl-00000009egB-0ztz
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 04:22:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00E3244D61;
	Tue, 22 Dec 2026 04:22:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6D71F000D9;
	Tue, 22 Dec 2026 04:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913370;
	bh=ceXx0YCQVY8t2BAj7oHXcS/ZyQbv1Lj3Z3sKAg8HRaY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Kbyy2hFGEIru/QRLEwBL07MvJfiqtL9tTGw+R6VhdAogxIVbO4MKq/7vslyYWUx8f
	 fUOlxQLkfa8Sp9bHAbMUnryLsDAOCMgBavp9n1z4I2+vykP23S504g3uPqvktXmgyF
	 RDwzZ8zGIZAARBkN3FwOeqsEgcTFaVIhKN4uQq0CQY3hjTJzqfBl1S+Esl6CtEa+hX
	 i/jlZaQrs2L1PevjGjekIuZsJuQXouRyVcEw9qXMyFfUfSEpcfqmBhGnR/HLjQk4C7
	 ugCkM40tDTZ0k8rpuLKYKZ1ScoGM1xH/+YMw95lRFiNvVFHPcT0KpokIJi2qoi+bho
	 suSwGZjHqZIJw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 05/27] PCI: liveupdate: Add helpers to preserve
 struct pci_saved_state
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
In-Reply-To: <20261102153656.1431701-6-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-6-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334516.2593083.5574882475778515933.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=898; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=SiYT8QmZ+i978JTD4HQcbr6xBncLjobpFdnK+luWl5g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsJzHkMh9vFLptb9M3Kwgv4Dr6+HKqYYCgW8
 roBFRqHtsuJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CQAKCRC7dyhM23N6
 3gugD/49XJSF7nj0+XAnrwFM2don9exi/WCiFvSc3/CpZnEGwRgfOeeu332/ZqWFDrzjaDolPKA
 WRUy9niv3Trqx3SDYh57pI5czdVSDVCGTPQ6htjj8e2J2gP7qkRjL7Uz+2y2Fqoblrwbv49g8W/
 LtACcrfxFMDjrilz5MNwkcyQHV5s2RE09BbqYxcoRbE7GnJ0S736iu+zxhDrZQIrunhajrUgfX/
 TmGq6OH0/4cCUqbAHCfBIDnUzaHTPEiVcKlbPalDUc3MHdXdakxxzhdyLjipYyrD60Jil3x7Qxw
 V1agkaM732Lp2UnGDyu49UN7mghO2deTXxer8HbDbh0xbIIe2Xj/U5MLAVnRoMCOFjpPSQE97Ix
 ToPiMdi7KD4sCWGMmy15utAn9iF1gGqt3nIxlGZ+6QFFYPmNbbekC+I9s6Ws/GPcpG770dDBFtK
 j3vVafVBPWGR4UJgMWN40IB0C14ATFhfYVzLclQqRvJS0eeK2fgkOmHt144UqUSDwIsQefgh8Cn
 fD8SSxYGVj4x6ylZ7ut+MxSuwqen6XMR2HFejPItV1T6og0S2Rf7D/aeGR/Ya2rBcH8Q7nZvSNN
 4bt9Nx55GSN8ciUbmvrG6cWI9s2TVPpKV5pSb84aPAPIojXJu+MrmhkH/8W3vUz5aa3aHPKrj44
 F/OLXfTDbyITXaQ==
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

On Mon, 02 Nov 2026 07:36:34 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Drivers that keep a device running across Live Update need to hand the
> state they captured with pci_store_saved_state() to the next kernel,
> since the next kernel never sees the device in that state. VFIO, for
> example, captures it at first open and uses it to restore the device
> when the last user closes it.
> 
> struct pci_saved_state is private to the PCI core and its in-memory
> layout is not a stable ABI. Add helpers to serialize it into a
> caller-provided buffer and rebuild it in the next kernel with a stable
> struct pci_saved_state_ser ABI. Using caller-provided buffers allows
> drivers to embed the serialized saved state directly in their own
> KHO-preserved data with a single allocation and lifetime.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


