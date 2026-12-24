Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240B2606A326
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BZPMuaMf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd81KyQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w5dnOwhVVi6fSAQSEzuNEXn2QHI2gxrIW54gsSx886I=; b=BZPMuaMfL0gxRG
	rIiWxVofL+nWAD0jBUNxenz3qjfGn8Dq/HZ3WZba1f0XW21y/AhGddIHiwRgQe8291Jg6S47y3CBc
	1ss3XduUo1DSdgQjXufCL6Y6kaoRmhLjYCF0zdct3cahONr1jPhZon5VUwaakmA9MWj+8WQYzyMSj
	avyp8+boQZZ4SWXd5rrmoUvkmsxiI6Fw49Bj+2rrPrBhm4nclSgTeNkVTVY5UmARa8aJTzfrCz1oy
	yUwUwNnL7n8o4WGTyhXkOLO3MptY6FWxBfc0Krc8+5JPMzAzaJxqctGIEjO2wUhwruPjOTn9WPoh3
	y7LklwvvgAUr8Qv3XGyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghH2-0000000F0o6-3evC;
	Thu, 24 Dec 2026 11:46:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghH1-0000000F0nW-3YeL
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 11:46:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E67A4183F;
	Thu, 24 Dec 2026 11:46:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E5B1F000DB;
	Thu, 24 Dec 2026 11:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112779;
	bh=w5dnOwhVVi6fSAQSEzuNEXn2QHI2gxrIW54gsSx886I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Zd81KyQoHp+/2mAV3T0lvIaF56uMYDl5pe9z+rr9n8l78ixQZCJv9SG1iNNARswbp
	 jyfbxQaq5wia/gdFxMoHjmSVohJGirdVua4ZKBv8pYeR/kfegn6dR7XehWfC6c00f0
	 w/Aqgziyr/BeF2nPBXZ98FqXYa13lNwu6HJaxLySM+pIgrXuuUe9zkZaQ/kZ466Em6
	 2p19wYCTsY4Bm+WlTbczn5gBpqpGNXaqymZR2XkVqAAgvaJuCB8YiTP9y9rkW71Yzn
	 P9AfTOMi28JzdBfbwXmuEnsC4Tx8KLuKaaeC1FPinTkhumjRWALyAAGfauJGj4Cb18
	 bWdU3NKcavlsw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 06/18] liveupdate: Don't WARN if tracking a
 retrieved file fails
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-7-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-7-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.7765342552140987311.b4-review@b4>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Handle a failure to add a retrieved file to luo_preserved_files instead
> of triggering a WARN_ON(). Make the failure permanent, and keep the file
> until the file set is finished, like any other retrieved file. Only warn
> if the file is already tracked (-EBUSY), which would be a kernel bug,
> since a retrieved file is always a new file.
> 
> xa_insert() can fail with -ENOMEM, and userspace can trigger that with
> LIVEUPDATE_SESSION_RETRIEVE_FD, so warning about it lets userspace crash
> systems with panic_on_warn.
> 
> The handler has already consumed the preserved state when this happens,
> so the retrieve can't be retried. Keeping the file ensures that its
> resources are not released before the file set is finished. When
> finishing the file set, only erase successfully retrieved files from
> luo_preserved_files, so that the id of a file that was never added
> doesn't erase the entry of another file.
> 
> Fixes: 00d0b372374f ("liveupdate: prevent double management of files")

I think it makes sense to merge it earlier as a fix. What do you say?

-- 
Sincerely yours,
Mike.


