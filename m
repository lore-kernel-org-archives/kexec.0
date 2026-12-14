Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1629606A33A
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkfgXYd2;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZIpVDGqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u1Gj/YHL84IEhv59fWwhE8V3JgA6P+iMuCA+SmPzs5k=; b=rkfgXYd2che+phnRgcIjhFG4qj
	BXWm0YbYC2kK0dKdSBSqI1Mqdtw6LnVmT7uJUWkc3XfqdwWvqI+Srx68l/gF3J3Xelw7mgmJwc0B6
	V8FFLgczvuATZ3RyLOXqHdXPKaIHQOi+0BxKhVDFMXADFKMUylvdMOxtSF1Tu5DoiBaEFqNjgJrKZ
	XZvCO6+TQbSPRGTTOOKk2TTGzPT5crDMK2p6bBR54Hr8glb/pIFlSJabtRbsKsvLb9D9X0K5IWdpe
	5Es0eC955q5rulW3d4aS6nBFNTSXaL3jtvRfausfxwqep8gPT6Uj84jGcNK+7tAAK1BTzYgDwSbcY
	f6aMSKBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1iB-00000006l12-3TXN;
	Mon, 14 Dec 2026 08:47:11 +0000
Received: from out-40.mta1.migadu.com ([2001:41d0:203:375::28] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1i8-00000006l06-3DYa
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:47:11 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=AGJtcCye/wZ/uC+7OKZSSkfkdaXvZFksqW/4UsSUteI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797238026; v=1; x=1797842826;
 b=ZIpVDGqXBCCKGb6NxuI9bfrZaWVFR5/7ijAVD6HsPmFGrjB93LIm4p90J3lJJ/HE8ll/KIYC
 c8AUCs09JP6Y6fUkk/41+DWRS41XRZEE9QH89iU9PCpzEyYMKBb02/pz74iTISDWVZLJ8xOubYg
 5IbbmxXtAw5ZBG2F4yVHJghU=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 9a286f4b358e296a;
	Mon, 14 Dec 2026 08:47:05 +0000
X-Mizu-Trace-ID: 9a286f4b358e296a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:46:56 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, vschneid@redhat.com,
	sourabhjain@linux.ibm.com, srikar@linux.ibm.com,
	kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
Message-ID: <ax-tAMAatcXGeiUm@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora>
 <axt1VfnyAg5a-4x-@chrisdown.name>
 <ax-XMbd-_PapAX4f@fedora>
 <ax-kTmRfUKAsfytc@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax-kTmRfUKAsfytc@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004710_019884_ED861E5C 
X-CRM114-Status: GOOD (  17.09  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 at 08:09am, Chris Down wrote:
> Hi Baoquan,
> 
> Baoquan He writes:
> >fixing it is adding .shutdown(), but not fixing kdump. I am very conservative
> >about this because I doubt how much we can really benefit from adding lock
> >or whatsoever to support vmcore dumping during kexec reboot. Adding a lot of
> >code and complexity to make it is not worth.
> 
> Thanks, that's fair, and I agree that adding the missing .shutdown() or
> fixing a broken shutdown is the right fix for devices left in flight. The
> reason I still care is that finding which driver is missing it, or is
> misbehaving in it, is much easier with a vmcore than without one.

I personally do not suggest spending much effort to add code complixity
because all the on-flight DMA corrupting kernel happened in 2nd kernel,
usually it was intermittent observed and mostly it corrupted initramfs
region because it's bigger. We had never met corruption happening in 1st
kernel during shutting down or jumping. The special handling of virtio
.shutdown() could cause that failure during shutdown period. If you
research the virtio device .shutdown() adding and the followup fixing, it
could be an exceptional one, that's why I said it could be not worth
solving it.

> 
> I have an alternative version that I believe is much simpler than this
> one, and it doesn't add a second lock. Would you be OK with me sending it
> as v2 so you can judge it on its own?

And I suddenly noticed you add CC to kernel-team@meta.com when I replied
to you in last mail, you are probably from Meta. As you know, I have an
conflict and argument with your colleagues in xswap/vswap thing even
though we agree to collaborate, who knows. I need to stay out of your
patch reviwing in case you might think I am against you. You can repost
with new way anyway, I believe Mike and other maintainers, reviewers can
have a look. If I like your patch, I will ack. I will mute if if I still
reserve my opinion.

Thanks
Baoquan

