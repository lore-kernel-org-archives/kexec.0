Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912CD606A31D
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 16:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ryaWhdmx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qqPAspL2Hqf5G7pYHXo74w511G3mLAKY4L6M7/PTDAw=; b=ryaWhdmxl30WhL22nLUWIsmDPf
	xPZ/yDfAw7Oo9sxui2M2+HHMSBj4Dxg9PAhmUYUAQCJCfZK5i6H7MaCNTSdEZPDAlw7lcSYm8jq4C
	Vk+W2EKKJUwvq+0S7u4wxZS2y9S8/Bvfd3ZEveh9O7aMZF/DATREXV2JDRR0C6Bpy1sLUtenVzRyk
	VBNNezOO7PKZPMGWHgj1oO0FkHwA4fqZgUIDBkKh4t0Hllvl5zYuoLOVhHZqwk7oWv+PKpJa4YAkr
	zA0zgZW+KHAV4p8/OxUDWhoDh75nz5uzR1x3aX2bDz08tndh12dXckOPFX6vLExI8A2eVl1Tk93QJ
	Qe9OKL0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Be-00000001Geh-4Axr;
	Fri, 11 Dec 2026 16:09:34 +0000
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Bb-00000001GeC-3nbu;
	Fri, 11 Dec 2026 16:09:31 +0000
Date: Fri, 11 Dec 2026 08:09:31 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	David Matlack <dmatlack@google.com>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>,
	Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Paul Walmsley <pjw@kernel.org>,
	Pranjal Shrivastava <praan@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>,
	kexec <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
Message-ID: <axwgO_o0CmKt5Tiu@infradead.org>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org>
 <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org>
 <2vxzzeumtyul.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2vxzzeumtyul.fsf@kernel.org>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
> >> it, since that's how drivers like vfio-pci are expected to preserve
> >
> > The main concert is adding it without a real user, which is a complete
> > no-go.  But even with a user like vfio-pci (which should have been part
> > of the series) this looks dangerous enough to not be exported globally.
> 
> Why do you say it is dangerous? What's so bad with modules being able to
> register with live update?

That you can now persist arbitrary state for every piece of loadable
code.  This includes every bit of malware.


