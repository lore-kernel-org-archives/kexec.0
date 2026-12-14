Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBEC606A6A8
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3rMpaDpB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V003svjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zHKgfjXVVt0ZGlw0qy0MY9YqoBBvWqPMffSZe9bUtmk=; b=3rMpaDpB1exhsy
	4tSILiz3rt9fPkGSG4fmxpYVstq+lx9EyeXcbk1GlkXG1EQh4mxI7XuPPUBMC6JSX8yNJbgOktu/Q
	VyvjdLK0PH9J8fd64GE9MUrkQ0Rfun4aamF0mcYKI1bYEc3VqdGua45/S39u33ozlyIklsmTb79tu
	IhLhP8ua9l11ozOtnIuSM+TmP1KjElOgB6hm+h6qIXiG/taFxvULRGNYkJQgZjKarHCuuiH69QZbT
	3gZhouze8xiOgvJo3cjwkCUQ8M+QjT0QaerZGEe+rUzQjfUaorPdHMYrlCpzelikeKyaZ/9I/heGT
	FYkNGcEAsy6xMhAVfRug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugQ-00000005w9i-371Q;
	Mon, 14 Dec 2026 01:16:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcugO-00000005w7N-2zxx
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 01:16:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2669B611A3;
	Mon, 14 Dec 2026 01:16:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A39C1F0157D;
	Mon, 14 Dec 2026 01:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211011;
	bh=zHKgfjXVVt0ZGlw0qy0MY9YqoBBvWqPMffSZe9bUtmk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=V003svjllOnsv3s5itAXZdJYG9Tu0hGVcvJBLf9hKBUIBA23x/T9Xd964I9Xg2CDW
	 zgrH9ev2xmX6YhCxjf1Cg88nofHK42bAGTob47h25sw/i9AqvSolOpXEllLlj2/oJ6
	 VOTxClpFpbXCd3TLYuD7Nj7OVBXCON+DBuEmpuGqK6Bt99ZUlX0Bybl0FcsXM/3910
	 bjAWv1OsbP2BX27a2WueZPh1IgGzO8sl9qv1sNKuD6Z+yRGgxgy2lmqalIl50jBBmS
	 2UnMQXfwmxvZhRd4yVhaUA+ac/CkkBBZ1UzQJTdCz2L/jAidYvC9S5rT4LbdUkMA41
	 XNJ986WG3ua0A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 15/18] selftests/liveupdate: Test memfds and LUO
 interactions in luo_tmpfs
From: Pasha Tatashin <tatashin@kernel.org>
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
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-16-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-16-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099445.2127881.8976962019126702769.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=754; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=mUb4onyey6L80w9ZtXsHANJXegvt9W4S8b59Y3xaTb4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N2pTSo3mgb4vpNyCs3/XNejCtE7GlP8b1xc
 RzcjgPwM0WJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdgAKCRC7dyhM23N6
 3pHmD/9NxNTTNH0zOXlN23WFOFjiVidA5cCX44wkPGl20DDvKsAI/5kFzzhiawgwO3fr4m69U+c
 Y4qpBBQx0Dr3zdPV8ckXTl+rtAAN+BrFiXkCoHx3OAW9mUapsNz1VhWK1hwtkPivylBfAXlrReq
 g7MVqVLRHAFe1v3IA4N/lzKGSfdS/hrslJsALUKUBH0thMa87cqds+nhXBOOdAFpB8b28RWs8dp
 0A/9vyuWPkZNeK3K+PaE+twgmPRPXRfHFdUIWJ4nscDxwjp7eGhzWb4rbfZj7ftpiuHumltqsqP
 C8M8Gc4H37zoqfNrI+hWm+x1iFPJx+MP7Dnl6y03uCRB9alzxOoa6ybcmWTW0J8lkqGk6YUQPYP
 /tUHzTdfg+8gl47KSOrOtTa0gdqikrTWAwaniJW9VmclEth5ABS6iZLM+f87LFYNf6hhxAhPgnB
 gWwtTo+I6h6q1Tv6eUbUIX36qTpPFXZwe3s0LHqcSfZcvcnDc9iUa+HysWEmn0/u15pecbVXAYw
 2+j24EqTg3qKsZ4BIQoUe2a0uKP+Jwxd1UnambdgE+jwcr7iTeWxs+Mfiv4VZkdEtvDYZW6m0fs
 Gr/8mP6ZYrxu7ADdaJo8KSBER5pOLHngwe56HPw6VR4dgmYprxC5mGWab7e1Lt+3nmu/Ilej3GT
 Ea8RzApJcBPzOoQ==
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:20 +0000, David Matlack <dmatlack@google.com> wrote:
> Add test cases to luo_tmpfs that check that memfds are retrieved as
> memfds, with their seals and file position, and only without a retrieve
> argument, while tmpfs files can only be retrieved with one.
> 
> Also check that invalid retrieve arguments fail and can be retried after
> fixing them. Retrieving a token again fails with -EBUSY with an
> argument, and returns the same open file without one. Files can't be
> retrieved from outgoing sessions. A file that LUO already manages can't
> be the target, whether it is preserved in an outgoing session or was
> already retrieved.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


